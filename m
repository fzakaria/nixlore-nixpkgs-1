From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_soupault:_4.8.0_=E2=86=92_4.9.0_+_mirrors_+_by-?= =?utf-8?q?name?=
Date: Tue, 19 Mar 2024 16:51:58 +0000
Message-ID: <297200.rc1530749867@nixpkgs.nixlore.dev>
In-Reply-To: <297200.rc1530703530@nixpkgs.nixlore.dev>
References: <297200@nixpkgs.nixlore.dev> <297200.rc1530703530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297200#discussion_r1530749867
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/soupault/package.nix b/pkgs/by-name/so/soupault/package.nix
> @@ -8,19 +8,19 @@
> [...]
> -    owner = "PataphysicalSociety";
> -    repo = pname;
> -    rev = version;
> -    hash = "sha256-/QpT0zgrfMgRKjHyLHugaAlICpPkqaQ7f8fFAL0P02Y=";
> +  src = fetchzip {
> +    urls = [
> +      "https://github.com/PataphysicalSociety/soupault/archive/${version}.tar.gz"
> +      "https://codeberg.org/PataphysicalSociety/soupault/archive/${version}.tar.gz"

https://github.com/NixOS/nixpkgs/pull/286124#discussion_r1492214480

We already had this convo. Those ‘helpers’ are just more verbose wrappers for this exact tarball & neither support mirrors (unlike `fetchzip`) making fetching packages less resilient as distributing them across multiple servers is an improvement; Microsoft GitHub goes downs & Codeberg goes down, but rarely both. Please stop butting in with this.
