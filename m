From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fetchurl: remove most mirrors
Date: Tue, 20 May 2025 18:03:58 +0000
Message-ID: <409110.rc2098580500@nixpkgs.nixlore.dev>
In-Reply-To: <409110.rc2098439973@nixpkgs.nixlore.dev>
References: <409110@nixpkgs.nixlore.dev> <409110.rc2098439973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409110#discussion_r2098580500
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/mirrors.nix b/pkgs/build-support/fetchurl/mirrors.nix
> @@ -193,129 +123,53 @@
> [...]
> +    "https://download-mirror.savannah.gnu.org/releases/freetype/"
>    ];
>  
>    # SourceForge
>    sourceforge = [
> +    # TODO: What is the difference? Do we need both?
>      "https://downloads.sourceforge.net/"
>      "https://prdownloads.sourceforge.net/"

They could be serving different files depending on `Host:`. I thought maybe `pr` might be for pre‐release. However, it seems like they both eventually redirect to `prdownload.sourceforge.io`. `prdownloads.sourceforge.net` takes one less redirect hop, but `downloads.sourceforge.net` feels more canonical, so I’ve gone with that.
