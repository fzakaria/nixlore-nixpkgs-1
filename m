From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] radarr: build from source
Date: Tue, 27 May 2025 08:25:00 +0000
Message-ID: <384974.rc2108563960@nixpkgs.nixlore.dev>
In-Reply-To: <384974.patch.cc80c8881bb2@nixpkgs.nixlore.dev>
References: <384974@nixpkgs.nixlore.dev> <384974.patch.cc80c8881bb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384974#discussion_r2108563960
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/servarr-ffmpeg/package.nix b/pkgs/by-name/se/servarr-ffmpeg/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +      "--enable-bsf=av1_frame_merge"
> +      "--enable-bsf=av1_metadata"
> +    ];
> +
> +    doCheck = false;
> +
> +    meta = {
> +      inherit (old.meta) license mainProgram;

`old.meta.mainProgram` is `ffmpeg`, which is explicitly disabled in this derivation. Maybe just set `mainProgram = "ffprobe";`.
