From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corrupter: init at 1.0
Date: Fri, 22 Dec 2023 15:54:13 +0000
Message-ID: <268382.rc1435179833@nixpkgs.nixlore.dev>
In-Reply-To: <268382.patch.0438b1bb65ca@nixpkgs.nixlore.dev>
References: <268382@nixpkgs.nixlore.dev> <268382.patch.0438b1bb65ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268382#discussion_r1435179833
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/corrupter/package.nix b/pkgs/by-name/co/corrupter/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +, buildGoModule
> +, fetchFromGitHub
> +, nix-update-script
> +}:
> +
> +buildGoModule {
> +  pname = "corrupter";
> +  version = "1.0";

```suggestion
  version = "1.0-unstable-YYYY-MM-DD";
```
need to add the `-unstable-YYYY-MM-DD` tag to version as noted below. the date is from the revision used.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming
> If a package is a commit from a repository without a version assigned, then the version attribute should be the latest upstream version preceding that commit, followed by -unstable- and the date of the (fetched) commit. The date must be in "YYYY-MM-DD" format.
