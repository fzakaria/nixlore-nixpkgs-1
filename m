From: "biscanli" <biscanli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pied: add and update dependencies
Date: Fri, 23 May 2025 22:16:10 +0000
Message-ID: <408544.rc2105482898@nixpkgs.nixlore.dev>
In-Reply-To: <408544.rc2101083187@nixpkgs.nixlore.dev>
References: <408544@nixpkgs.nixlore.dev> <408544.rc2101083187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408544#discussion_r2105482898
X-GitHub-Login: biscanli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pied/package.nix b/pkgs/by-name/pi/pied/package.nix
> @@ -25,11 +27,14 @@ flutter327.buildFlutterApplication rec {
>      gst_all_1.gst-plugins-base
>      gst_all_1.gst-plugins-good
>      gst_all_1.gst-plugins-bad
> +    killall
> +    piper-tts

After some testing on my end, it looks like `lib.getExe` doesn't need the path to exist to be able to reference it. Perhaps nix just handles making sure the path exists if the function is calling for a path. This explanation makes sense to me and your testing suggests its harmless to remove the dependency so I will go ahead and accept the suggested change!
