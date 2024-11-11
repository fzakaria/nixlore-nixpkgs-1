From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ffmpeg-livepeer: init at 7.0.1; livepeer: 0.5.20 -> 0.8.0
Date: Mon, 11 Nov 2024 13:25:01 +0000
Message-ID: <354396.rc1836667371@nixpkgs.nixlore.dev>
In-Reply-To: <354396.rc1836557640@nixpkgs.nixlore.dev>
References: <354396@nixpkgs.nixlore.dev> <354396.rc1836557640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354396#discussion_r1836667371
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ff/ffmpeg-livepeer/package.nix b/pkgs/by-name/ff/ffmpeg-livepeer/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +}).overrideAttrs
> +  (old: {
> +    pname = "ffmpeg-livepeer";
> +    buildInputs =
> +      old.buildInputs or [ ]
> +      ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +        apple-sdk_11
> +      ];

It’s probably not going to be tomorrow because of events and happenings. We started a bit late because of builders catching fire. Probably a few more days, but I think it’s fine to wait until the merge rather than adding `overrideAttrs` hacks.
