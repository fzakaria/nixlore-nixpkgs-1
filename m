From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NDI6 SDK + DistroAV obs-studio plugin
Date: Sun, 29 Dec 2024 12:48:53 +0000
Message-ID: <368924.rc1899125259@nixpkgs.nixlore.dev>
In-Reply-To: <368924.patch.24ff7ae79001@nixpkgs.nixlore.dev>
References: <368924@nixpkgs.nixlore.dev> <368924.patch.24ff7ae79001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368924#discussion_r1899125259
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/distroav/default.nix b/pkgs/applications/video/obs-studio/plugins/distroav/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Network A/V plugin for OBS Studio (formerly obs-ndi)";
> +    homepage = "https://github.com/DistroAV/DistroAV";
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [ globule655 ];
> +    platforms = platforms.linux;
> +    hydraPlatforms = ndi-6.meta.hydraPlatforms;

```suggestion
```
Since this depends on an unfree package, Hydra will never build it.
