From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpv-osc-modern, modernx, modernx-zydezu: init
Date: Thu, 21 Mar 2024 08:39:12 +0000
Message-ID: <296835.rc1533435539@nixpkgs.nixlore.dev>
In-Reply-To: <296835@nixpkgs.nixlore.dev>
References: <296835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296835#discussion_r1533435539
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/wrapper.nix b/pkgs/applications/video/mpv/wrapper.nix
> @@ -33,6 +34,9 @@ let
>      ] ++ lib.optionals mpv.vapoursynthSupport [
>        mpv.vapoursynth.python3
>      ]);
> +
> +    availableFontPaths = map (x: "${x}/share/fonts") (builtins.filter (n: builtins.pathExists "${n}/share/fonts") scripts);

Hmm I think this causes "Import from derivation" (IFD) something which Hydra doesn't allow running. It happens when you evaluate a Nix variable, based on the contents of a derivation - meaning you have to build the derivation in order to evaluate the variable - something that the engineers of Hydra didn't want it to experience it. 

However, I think there are other places where this happens in this file where this happens, and most importantly, CI is green. So I guess this is OK.
