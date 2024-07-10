From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surfer: init at v0.2.0
Date: Wed, 10 Jul 2024 20:44:04 +0000
Message-ID: <324637.rc1672961228@nixpkgs.nixlore.dev>
In-Reply-To: <324637.patch.be9a31666067@nixpkgs.nixlore.dev>
References: <324637@nixpkgs.nixlore.dev> <324637.patch.be9a31666067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324637#discussion_r1672961228
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surfer/package.nix b/pkgs/by-name/su/surfer/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    libxkbcommon
> +    libGL
> +    stdenv.cc.cc.libgcc
> +  ];
> +
> +  # wayland and x11 libs required at runtime since winit uses dlopen
> +  runtimeDependencies = [
> +    openssl

```suggestion
```
this is already dynamically linked. patching all rpaths with this is unnecessary
