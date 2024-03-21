From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpv-osc-modern, modernx, modernx-zydezu: init
Date: Thu, 21 Mar 2024 17:15:51 +0000
Message-ID: <296835.rc1534325670@nixpkgs.nixlore.dev>
In-Reply-To: <296835.rc1533435539@nixpkgs.nixlore.dev>
References: <296835@nixpkgs.nixlore.dev> <296835.rc1533435539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296835#discussion_r1534325670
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

> My afterthoughts are multiple OSCs aren't common, and we can always do this in a new PR if wanted :)

Oh Actually I didn't want you to revert this. I really meant what I wrote at the end that "I guess this is OK". I just wanted you to acknowledge that what you were doing is a bit fishy, and wanted to share that thought.
