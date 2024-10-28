From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssldump: 1.7 -> 1.8-unstable-2024-10-16; fix darwin
Date: Mon, 28 Oct 2024 16:31:47 +0000
Message-ID: <351841.rc1819382836@nixpkgs.nixlore.dev>
In-Reply-To: <351841.patch.e7b4ab5f1188@nixpkgs.nixlore.dev>
References: <351841@nixpkgs.nixlore.dev> <351841.patch.e7b4ab5f1188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351841#discussion_r1819382836
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ssldump/default.nix b/pkgs/tools/networking/ssldump/default.nix
> @@ -30,9 +30,12 @@ stdenv.mkDerivation rec {
>      openssl
>    ];
>  
> -  prePatch = ''
> +  # fdatasync function prototype is needed for darwin as it exists but is not
> +  # declared in unistd.h

I am not sure this is right. The only definition of `fdatasync` I can find in the SDK has this prototype:

```c
int fdatasync(struct proc *, struct fdatasync_args *, int *);
```

Are you sure this works correctly at runtime?
