From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smc-fuzzer: init at 0-unstable-2020-12-23
Date: Mon, 05 Aug 2024 23:18:03 +0000
Message-ID: <332586.rc1704714188@nixpkgs.nixlore.dev>
In-Reply-To: <332586.patch.7dce60342b47@nixpkgs.nixlore.dev>
References: <332586@nixpkgs.nixlore.dev> <332586.patch.7dce60342b47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332586#discussion_r1704714188
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smc-fuzzer/package.nix b/pkgs/by-name/sm/smc-fuzzer/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +}:
> +
> +# This isn’t just useful for fuzzing; it can also be used to explicitly
> +# communicate with the SMC.  That makes it useful in system management,
> +# e.g. querying / controlling charge status of an Apple laptop.
> +stdenv.mkDerivation {
> +  pname = "smc-fuzzer";
> +  version = "20201223";

```suggestion
  version = "0-unstable-2020-12-23";
```
From the [Package Naming Conventions](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming):

> * If a project has no suitable preceding releases - e.g., no versions at all, or an incompatible versioning / tagging schema - then the latest upstream version in the above schema should be 0.
>
>   Example: Given a project that has no tags / released versions at all, or applies versionless tags like latest or YYYY-MM-DD-Build, a commit authored on March 15, 2022 would have version = "0-unstable-2022-03-15".
