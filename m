From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] modules/virtualisation: add shared options, merge various diskSize options
Date: Wed, 04 Sep 2024 17:20:01 +0000
Message-ID: <339535.rc1744161471@nixpkgs.nixlore.dev>
In-Reply-To: <339535.patch.94634e82f805@nixpkgs.nixlore.dev>
References: <339535@nixpkgs.nixlore.dev> <339535.patch.94634e82f805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339535#discussion_r1744161471
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/macos-builder.nix b/nixos/modules/profiles/macos-builder.nix
> @@ -223,12 +248,16 @@ in
>      '';
>  
>      virtualisation = {
> -      diskSize = cfg.diskSize;
> +      diskSize = lib.mkDefault 20 * 1024;

```suggestion
      diskSize = lib.mkDefault (20 * 1024);
```
