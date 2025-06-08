From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] radarr: build from source
Date: Sun, 08 Jun 2025 16:36:27 +0000
Message-ID: <384974.rc2134763372@nixpkgs.nixlore.dev>
In-Reply-To: <384974.patch.cc80c8881bb2@nixpkgs.nixlore.dev>
References: <384974@nixpkgs.nixlore.dev> <384974.patch.cc80c8881bb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384974#discussion_r2134763372
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/servarr-ffmpeg/package.nix b/pkgs/by-name/se/servarr-ffmpeg/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +  withX264 = false;
> +  withX265 = false;
> +  withXml2 = false;
> +  withXvid = false;
> +  withZimg = false;
> +  withZlib = false;
> +  withZvbi = false;
> +}).overrideAttrs

I have a feeling @emilazy might be opposed to having a package definition only consist of an override and overrideAttrs, but I see that you copied this over from how [jellyfin-ffmpeg](https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/by-name/je/jellyfin-ffmpeg/package.nix) is implemented. Maybe one of the ffmpeg package maintainers (also @Atemu and @jopejoe1, besides Emily) can chime in about their stance on in-tree ffmpeg forks and what they are supposed to look like?
