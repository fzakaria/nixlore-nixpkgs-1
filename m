From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cups3: init
Date: Wed, 22 May 2024 20:01:19 +0000
Message-ID: <313745.rc1610575294@nixpkgs.nixlore.dev>
In-Reply-To: <313745.rc1610539238@nixpkgs.nixlore.dev>
References: <313745@nixpkgs.nixlore.dev> <313745.rc1610539238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313745#discussion_r1610575294
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pappl2/package.nix b/pkgs/by-name/pa/pappl2/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +, enablePng ? true
> +, enableUsb ? true
> +, enablePam ? true
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "pappl2";
> +  version = "unstable-2024-05-22";

1. Each and every one? A simple ripgrep on the codebase returns 224 matches for "0-unstable". 
   - OK, there are 1400 matches for "unstable". But the Nixpkgs codebase is hard to update...
3. The "precedent" is in the line 355 of [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/a0564731be68aa3aa461cb80924e8123c42a4d4f/pkgs/README.md?plain=1#L355-L357):

> If a project has no suitable preceding releases - e.g., no versions at all, or an incompatible versioning / tagging schema - then the latest upstream version in the above schema should be `0`.
> Example: Given a project that has no tags / released versions at all, or applies versionless tags like `latest` or `YYYY-MM-DD-Build`, a commit authored on March 15, 2022 would have `version = "0-unstable-2022-03-15"`.
