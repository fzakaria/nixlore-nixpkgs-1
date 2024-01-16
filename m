From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: 1.26.0 -> 1.31.0, use upstream wrapper
Date: Tue, 16 Jan 2024 18:12:46 +0000
Message-ID: <279285.rc1453800523@nixpkgs.nixlore.dev>
In-Reply-To: <279285.rc1450723932@nixpkgs.nixlore.dev>
References: <279285@nixpkgs.nixlore.dev> <279285.rc1450723932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279285#discussion_r1453800523
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/jdt-language-server/default.nix b/pkgs/development/tools/language-servers/jdt-language-server/default.nix
> @@ -1,102 +1,56 @@
> [...]
> -  version = "1.26.0";
> -  timestamp = "202307271613";
> +  version = "1.30.1";
>  
> -  src = fetchurl {
> -    url = "https://download.eclipse.org/jdtls/milestones/${version}/jdt-language-server-${version}-${timestamp}.tar.gz";
> -    sha256 = "sha256-ul/l7jsqg5UofiSu8gzm4Xg0z46HcRfmyqysamiKbFM=";
> +  src = fetchzip {

Looking at the existing code base, it seems like both `fetchzip` with `stripRoot = false` and `fetchurl` with `sourceRoot = "."` are used a lot. I think for this, I'll keep it as `fetchurl` to minimize changes in this PR since there doesn't seem like there are many differences.
