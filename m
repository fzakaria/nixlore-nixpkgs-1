From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discrete-scroll: minor fixes
Date: Fri, 06 Jun 2025 01:01:38 +0000
Message-ID: <385412.rc2131195658@nixpkgs.nixlore.dev>
In-Reply-To: <385412.patch.9aaef07c4dba@nixpkgs.nixlore.dev>
References: <385412@nixpkgs.nixlore.dev> <385412.patch.9aaef07c4dba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385412#discussion_r2131195658
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/discrete-scroll/package.nix b/pkgs/by-name/di/discrete-scroll/package.nix
> @@ -10,7 +10,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    src = fetchFromGitHub {
>      owner = "emreyolcu";
> -    repo = "discrete-scroll";
> +    repo = finalAttrs.pname;

please revert this change, using `finalAttrs.pname` is an anti pattern
