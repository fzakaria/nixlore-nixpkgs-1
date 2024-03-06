From: "tschan" <tschan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Double Commander (pkgs.doublecmd) will not mount drives when clicked on bar and will not display filetypes icons in folders
Date: Wed, 06 Mar 2024 11:55:49 +0000
Message-ID: <277556.c1980708251@nixpkgs.nixlore.dev>
In-Reply-To: <277556@nixpkgs.nixlore.dev>
References: <277556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277556#issuecomment-1980708251
X-GitHub-Login: tschan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure:
```nix
let
  luaWithPackages = pkgs.lua5_1.withPackages (ps: with ps; [
    # 'socket' module is needed by plugin
    luasocket
  ]);
in pkgs.doublecmd.overrideAttrs (finalAttrs: previousAttrs: {
  # this will patch rpath of the doublecmd binary to include systemd and
  # lua library paths for loading runtime libraries using dlopen
  # see: https://nixos.org/manual/nixpkgs/stable/#setup-hook-autopatchelfhook
  runtimeDependencies = [
    # liblua.so.5.1
    luaWithPackages
    # libudev.so.1
    pkgs.systemd
    # libudisks2.so.0
    pkgs.udisks
  ];
  # we want to just patch every ELF file in $out with the exception of
  # libunrar.so (because this fails with an error for some reason);
  # to achieve this we first disable autopatching, then do the recursive
  # patching of $out _before_ we copy libunrar.so and finally copy
  # libunrar.so to the appropriate place. if we don't do it this way
  # the autoPatchelf hook seems to get run after the postFixup phase
  # and will try to also patch libunrar.so.
  dontAutoPatchelf = true;
  postFixup = ''
    autoPatchelf $out
  '' +
  # copying libunrar.so into the doublecmd lib folder is a workaround to get
  # extraction of rar archives working. the extraction is done by a plugin
  # ($out/lib/doublecmd/plugins/wcx/unrar/unrar.wcx) which is a compiled
  # binary but apparently doesn't have a rpath patchable by patchElf.
  # because I don't know how to get it to search for libunrar.so in the
  # appropriate directory we can just copy the lib into the doublecmd lib
  # folder where the plugin will look for it as a last resort.
  ''
    cp "${pkgs.unrar}/lib/libunrar.so" "$out/lib/doublecmd/"
  '' +
  # additionally we need to make sure the lua interpreter knows where to look
  # for included modules. we do this by setting the LUA_PATH and LUA_CPATH
  # env vars for the doublecmd process
  ''
    wrapProgram "$out/bin/doublecmd" \
      --prefix LUA_PATH ";" "${luaWithPackages}/share/lua/5.1/?.lua" \
      --prefix LUA_CPATH ";" "${luaWithPackages}/lib/lua/5.1/?.so"
  '';
  # to be able to use runtimeDependencies and wrapProgram we need to include
  # additional build time dependencies
  nativeBuildInputs = previousAttrs.nativeBuildInputs ++ [
    # needed for runtimeDependencies
    pkgs.autoPatchelfHook
    # needed for wrapProgram
    pkgs.makeWrapper
  ];
});
```

I also enabled gvfs and udisk2:
```nix
services.gvfs.enable = true;
services.udisks2.enable = true;
```
