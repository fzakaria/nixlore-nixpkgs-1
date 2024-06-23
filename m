From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuba: 0.7.2 -> 0.8.1
Date: Sun, 23 Jun 2024 06:54:52 +0000
Message-ID: <321736.rc1649960912@nixpkgs.nixlore.dev>
In-Reply-To: <321736.rc1649698004@nixpkgs.nixlore.dev>
References: <321736@nixpkgs.nixlore.dev> <321736.rc1649698004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321736#discussion_r1649960912
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tuba/default.nix b/pkgs/applications/misc/tuba/default.nix
> @@ -67,20 +70,26 @@ stdenv.mkDerivation rec {
>      gst-plugins-base
>      (gst-plugins-good.override { gtkSupport = true; })
>      gst-plugins-bad
> -  ]);
> +  ]) ++ lib.optionals clapperSupport [

I may do that, but splitting output is still tricky by default. I probably won't have much time these days to push this change forward.
