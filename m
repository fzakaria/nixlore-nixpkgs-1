From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_soupault:_4.8.0_=E2=86=92_4.9.0_+_mirrors_+_by-?= =?utf-8?q?name?=
Date: Tue, 19 Mar 2024 16:19:42 +0000
Message-ID: <297200.rc1530703530@nixpkgs.nixlore.dev>
In-Reply-To: <297200.patch.1688927c1e36@nixpkgs.nixlore.dev>
References: <297200@nixpkgs.nixlore.dev> <297200.patch.1688927c1e36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297200#discussion_r1530703530
X-GitHub-Login: SuperSandro2000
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

Please use fetchFromGitHub/fetchFromGitea as they work more reliable and use less bandwith.
