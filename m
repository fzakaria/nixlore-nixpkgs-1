From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ffmpeg-livepeer: init at 7.0.1; livepeer: 0.5.20 -> 0.8.0
Date: Mon, 11 Nov 2024 12:17:34 +0000
Message-ID: <354396.rc1836586667@nixpkgs.nixlore.dev>
In-Reply-To: <354396.rc1836557640@nixpkgs.nixlore.dev>
References: <354396@nixpkgs.nixlore.dev> <354396.rc1836557640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354396#discussion_r1836586667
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

The current staging-next is for 24.11, which still has the 10.12 SDK as the default on x86_64-darwin. The work to make the 11.3 SDK the default is still in progress and hasn’t been merged yet.
