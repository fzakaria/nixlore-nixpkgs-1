From: "kylemanna" <kylemanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-keyring: chrome not detecting it
Date: Sun, 24 Aug 2025 23:23:52 +0000
Message-ID: <420969.c3218447023@nixpkgs.nixlore.dev>
In-Reply-To: <420969@nixpkgs.nixlore.dev>
References: <420969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420969#issuecomment-3218447023
X-GitHub-Login: kylemanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran in to this as well on non-NixOS install using `home-manager` for user pkgs.

The workaround for me was to wrap it and modify `LD_LIBRARY_PATH` as it never picked it up otherwise even if `libsecrets` was already installed.

Snippet that might be a helpful hint to others:
```nix
  pkgs.symlinkJoin {
    name = "brave-keyring";
    paths = [ pkgs.brave ];
    buildInputs = [ pkgs.makeWrapper ];
    # FIXME: libsecrets isn't found automatically for some reason
    # https://chromium.googlesource.com/chromium/src.git/+/master/docs/linux/password_storage.md
    # https://github.com/NixOS/nixpkgs/issues/420969
    postBuild = ''
      wrapProgram $out/bin/brave --prefix LD_LIBRARY_PATH : "${pkgs.libsecret}/lib"

      # Fix .desktop files to strip the absolute path
      for f in "$out/share/applications"/*brave*.desktop; do
        # If the .desktop is a symlink, replace it with a regular file so it can be modified
        [ -L "$f" ] && cp -f --remove-destination "$(readlink -f "$f")" "$f"

        # Patch Exec line to point strip absolute path while preserving args
        sed -i -E 's|^Exec=[^[:space:]]+([[:space:]].*)?$|Exec=brave\1|' "$f"
      done
    '';
  }
```

Also had to patch the `.desktop` files as they're hardcoded to the absolute path of the original brave binary, not the wrapper like I need. Maybe there's a better way to do the `brave.desktop` patch too, IDK?
