From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] styluslabs-write: init at 2024-10-12
Date: Tue, 08 Oct 2024 20:40:00 +0000
Message-ID: <346463.rc1792476849@nixpkgs.nixlore.dev>
In-Reply-To: <346463.r2355480222@nixpkgs.nixlore.dev>
References: <346463@nixpkgs.nixlore.dev> <346463.r2355480222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346463#discussion_r1792476849
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/styluslabs-write/sdl2_link_dynamic.patch b/pkgs/by-name/st/styluslabs-write/sdl2_link_dynamic.patch
> @@ -0,0 +1,29 @@
> +--- a/syncscribble/Makefile
> ++++ b/syncscribble/Makefile
> +@@ -265,22 +265,17 @@ else
> + # Linux - uses SDL 2.0.10 (branch write-linux); see scribbleres/SDL-Makefile.unix
> + 
> + SOURCES += linux/linuxtablet.c ../nanovgXC/glad/glad.c
> +-INCSYS += ../SDL/Release/include
> ++#INCSYS += ../SDL/Release/include

Nit:

```suggestion
+#INCSYS += ../SDL/Release/include -- SDL is no longer vendored, the distro's version is used instead
```
