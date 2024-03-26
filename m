From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fprintd (tests timeout)
Date: Tue, 26 Mar 2024 08:26:29 +0000
Message-ID: <299111.c2019805278@nixpkgs.nixlore.dev>
In-Reply-To: <299111@nixpkgs.nixlore.dev>
References: <299111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299111#issuecomment-2019805278
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overlay:
```nix
pkgs: pkgs0: {
  fprintd = pkgs0.fprintd.overrideAttrs {
    doCheck = false;
    doInstallCheck = false;
  };
}
```
Result:
```
> meson.build:140:18: ERROR: Dependency "pam_wrapper" not found, tried pkgconfig
```

Overlay:
```nix
pkgs: pkgs0: {
  fprintd = pkgs0.fprintd.overrideAttrs (self: super: {
    doCheck = false;
    doInstallCheck = false;
    buildInputs = super.buildInputs or [ ] ++ (with pkgs; [ libpam-wrapper ]);
  });
}
```
Result:
```
> Run-time dependency pam_wrapper found: YES 1.1.3
> Program xmllint found: NO
> Program python3 found: YES
> WARNING: You should add the boolean check kwarg to the run_command call.
>          It currently defaults to false,
>          but it will default to true in future releases of meson.
>          See also: https://github.com/mesonbuild/meson/issues/9300
>
> meson.build:156:8: ERROR: Problem encountered: Python3 module 'cairo' required by test suite not found
```

`pycairo` is already in the `buildInputs` of the package as it currently stands.
