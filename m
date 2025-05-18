From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: add patch to fix build on x86_64-darwin
Date: Sun, 18 May 2025 02:35:41 +0000
Message-ID: <408217.rc2094322700@nixpkgs.nixlore.dev>
In-Reply-To: <408217.patch.830ae2b830d6@nixpkgs.nixlore.dev>
References: <408217@nixpkgs.nixlore.dev> <408217.patch.830ae2b830d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408217#discussion_r2094322700
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/rclone/default.nix b/pkgs/applications/networking/sync/rclone/default.nix
> @@ -31,7 +31,11 @@ buildGoModule rec {
>      hash = "sha256-TNknN4Wr+SWuYWRQmfH7Xjih5WdoSC+ky70Zru1ODsw=";
>    };
>  
> -  vendorHash = "sha256-ms8mHUd6AxYW/OHwwad/34rx082xDK1lh6FIvFshIHM=";
> +  patches = [
> +    ./purego-update.patch
> +  ];

```suggestion
  patches = [
    # TODO: remove after updating to 1.69.3
    ./purego-update.patch
  ];
```
