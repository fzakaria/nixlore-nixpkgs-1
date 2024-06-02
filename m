From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asfa: init at 0.10.0
Date: Sun, 02 Jun 2024 21:27:18 +0000
Message-ID: <316730.rc1623655442@nixpkgs.nixlore.dev>
In-Reply-To: <316730.patch.502b1ac291b5@nixpkgs.nixlore.dev>
References: <316730@nixpkgs.nixlore.dev> <316730.patch.502b1ac291b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316730#discussion_r1623655442
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asfa/package.nix b/pkgs/by-name/as/asfa/package.nix
> @@ -0,0 +1,59 @@
> +{
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +  pkgs,
> +  ...

Packages inside nixpkgs are usually imported using `pkgs.callPackage package.nix {}` which populates this top attrset with the values of `pkgs`, e.g. `rustPlatform` or `fetchFromGitHub`. This means you can also use this for the dependencies.

```suggestion
  gawk,
  help2man,
  openssl,
  libssh2,
```

Note: there's also no need to put `...` when using `callPackage`
Note: `pkgs/by-name` imports every package with `pkgs.callPackage`
