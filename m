From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xkeysnail: fix build
Date: Thu, 27 Feb 2025 21:03:56 +0000
Message-ID: <385401.rc1974334620@nixpkgs.nixlore.dev>
In-Reply-To: <385401.rc1974310558@nixpkgs.nixlore.dev>
References: <385401@nixpkgs.nixlore.dev> <385401.rc1974310558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385401#discussion_r1974334620
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xk/xkeysnail/package.nix b/pkgs/by-name/xk/xkeysnail/package.nix
> @@ -1,38 +1,38 @@
> [...]
> -    sha256 = "0plcpb4ndzfsd5hj32m0g32swnhyph9sd759cdhhzmjvlq3j8q6p";
> +    hash = "sha256-12AkB6Zb1g9hY6mcphO8HlquxXigiiFhadr9Zsm6jF4=";
>    };
>  
> -  nativeBuildInputs = [ makeWrapper ];
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/mooz/xkeysnail/pull/181.patch";

Won't the derivation be broken again if he removes his fork?
