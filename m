From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ffmpeg-livepeer: init at 7.0.1; livepeer: 0.5.20 -> 0.8.0
Date: Mon, 11 Nov 2024 12:21:29 +0000
Message-ID: <354396.rc1836591172@nixpkgs.nixlore.dev>
In-Reply-To: <354396.rc1836557640@nixpkgs.nixlore.dev>
References: <354396@nixpkgs.nixlore.dev> <354396.rc1836557640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354396#discussion_r1836591172
X-GitHub-Login: reckenrode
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

Oh, right. ffmpeg is using the 15.0 SDK on stanging-next. My previous reply is correct in general but not relevant for ffmpeg.
