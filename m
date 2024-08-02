From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] undmg: 1.1.0 -> 1.1.0-unstable-2024-08-02
Date: Fri, 02 Aug 2024 23:03:18 +0000
Message-ID: <331826.rc1702387265@nixpkgs.nixlore.dev>
In-Reply-To: <331826.patch.dcd8a19b7c87@nixpkgs.nixlore.dev>
References: <331826@nixpkgs.nixlore.dev> <331826.patch.dcd8a19b7c87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331826#discussion_r1702387265
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/undmg/default.nix b/pkgs/tools/archivers/undmg/default.nix
> @@ -1,30 +1,47 @@
> [...]
> +  pkg-config,
> +}:
>  
> -stdenv.mkDerivation rec {
> -  version = "1.1.0";
> +stdenv.mkDerivation {
>    pname = "undmg";
> +  version = "0-unstable-2024-08-02";

According to the [recommendations for package versions](https://github.com/NixOS/nixpkgs/tree/master/pkgs)

> If a package is a commit from a repository without a version assigned, then the version attribute should be the latest upstream version preceding that commit, followed by -unstable- and the date of the (fetched) commit. The date must be in "YYYY-MM-DD" format

this should probably be:
```suggestion
  version = "1.1.0-unstable-2024-08-02";
```
