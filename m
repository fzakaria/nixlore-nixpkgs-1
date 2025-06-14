From: "JollyDevelopment" <JollyDevelopment@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] interstellar: init at 0.9.3
Date: Sat, 14 Jun 2025 17:21:00 +0000
Message-ID: <416560.rc2147032392@nixpkgs.nixlore.dev>
In-Reply-To: <416560.patch.8bcfa8361c7e@nixpkgs.nixlore.dev>
References: <416560@nixpkgs.nixlore.dev> <416560.patch.8bcfa8361c7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416560#discussion_r2147032392
X-GitHub-Login: JollyDevelopment
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/interstellar/package.nix b/pkgs/by-name/in/interstellar/package.nix
> @@ -0,0 +1,145 @@
> [...]
> +        libuchardet
> +        libunwind
> +        libva
> +        libvdpau
> +        lua
> +        mpv
> +        mujs
> +        nv-codec-headers-12

If I remove that I get:
```
[  +39 ms] Package ffnvcodec was not found in the pkg-config search path.                                                                                                                       
[        ] Perhaps you should add the directory containing `ffnvcodec.pc'                                                                                                                       
[        ] to the PKG_CONFIG_PATH environment variable                                                                                                                                          
[        ] Package 'ffnvcodec', required by 'mpv', not found   
```
... in angry red letters. The app does build, but I just iterated on those errors until I stopped getting errors when I made the buildInputs list.

Why do you think its not needed? (not a criticism, I want to learn.)
