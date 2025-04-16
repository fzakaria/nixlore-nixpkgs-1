From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sooperlooper: unbreak, moderinize
Date: Wed, 16 Apr 2025 06:28:39 +0000
Message-ID: <398722.rc2046174388@nixpkgs.nixlore.dev>
In-Reply-To: <398722.patch.26886efec9bb@nixpkgs.nixlore.dev>
References: <398722@nixpkgs.nixlore.dev> <398722.patch.26886efec9bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398722#discussion_r2046174388
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sooperlooper/package.nix b/pkgs/by-name/so/sooperlooper/package.nix
> @@ -67,9 +67,12 @@ stdenv.mkDerivation rec {
>      fftw
>    ];
>  
> +  # see https://bugs.gentoo.org/925275
> +  CPPFLAGS = "-fpermissive";

Upstream released 1.7.9 with "build fixes on Linux", have you tried that version?
