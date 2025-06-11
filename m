From: "ZeroEcks" <ZeroEcks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp: fix QR code scanning
Date: Wed, 11 Jun 2025 02:52:28 +0000
Message-ID: <415533.rc2139095786@nixpkgs.nixlore.dev>
In-Reply-To: <415533.patch.594528479711@nixpkgs.nixlore.dev>
References: <415533@nixpkgs.nixlore.dev> <415533.patch.594528479711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415533#discussion_r2139095786
X-GitHub-Login: ZeroEcks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/warp/package.nix b/pkgs/by-name/wa/warp/package.nix
> @@ -17,6 +17,7 @@
>    gtk4,
>    libadwaita,
>    zbar,
> +  libcamera,

I looked into the error and found references to pipewire, then checked the [`snapshot`](https://github.com/NixOS/nixpkgs/blob/cd9bf3369b9fc4ea0a6a8d91902a41d520580cb9/pkgs/by-name/sn/snapshot/package.nix#L62) package and saw it used `pipewire`. I tried adding it, and it works. The warning we saw is a red herring and unrelated.

```suggestion
  libcamera,
  pipewire
```
