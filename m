From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init: servo at 0-unstable-2024-09-09
Date: Thu, 12 Sep 2024 10:28:24 +0000
Message-ID: <337781.rc1756585835@nixpkgs.nixlore.dev>
In-Reply-To: <337781.patch.480915cd1515@nixpkgs.nixlore.dev>
References: <337781@nixpkgs.nixlore.dev> <337781.patch.480915cd1515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337781#discussion_r1756585835
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/servo/package.nix b/pkgs/by-name/se/servo/package.nix
> @@ -0,0 +1,164 @@
> [...]
> +    m4
> +    (python3.withPackages (
> +      ps: with ps; [
> +        virtualenv
> +        pip
> +        dbus
> +      ]
> +    ))

We can include `six` and `packaging` here, so we don't need `python312Packages.{six,packaging}` anymore since python3 is already python312.

```suggestion
    (python3.withPackages (
      ps: with ps; [
        dbus
        packaging
        pip
        six
        virtualenv
      ]
    ))
```

I also suggest writing this is as a binding to make things cleaner:

```nix
let
  customPython = python3.withPackages (
    ps: with ps; [
      dbus
      packaging
      pip
      six
      virtualenv
    ]
  );
in
rustPlatform.buildRustPackage {
...

  nativeBuildInputs = [
    cmake
    customPython
    ...
  ];
```
