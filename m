From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yt-dlp: move to by-name, add curl impersonation support
Date: Mon, 22 Jul 2024 12:18:20 +0000
Message-ID: <329015.rc1686456196@nixpkgs.nixlore.dev>
In-Reply-To: <329015.patch.0f0687f6b3c1@nixpkgs.nixlore.dev>
References: <329015@nixpkgs.nixlore.dev> <329015.patch.0f0687f6b3c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329015#discussion_r1686456196
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -17575,15 +17575,13 @@ self: super: with self; {
> [...]
> -  yt-dlp-light = callPackage ../tools/misc/yt-dlp {
> -    atomicparsleySupport = false;
> -    ffmpegSupport = false;
> -    rtmpSupport = false;
> -  };
> +  yt-dlp-light = (toPythonModule (pkgs.yt-dlp-light.override {
> +    python3Packages = self;
> +  }));

```suggestion
  yt-dlp-light = toPythonModule (pkgs.yt-dlp-light.override {
    python3Packages = self;
  });
```
