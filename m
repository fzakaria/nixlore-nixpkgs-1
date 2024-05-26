From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernelshark: 2.2.1 -> 2.3.1
Date: Sun, 26 May 2024 10:06:51 +0000
Message-ID: <290920.rc1615148520@nixpkgs.nixlore.dev>
In-Reply-To: <290920.patch.c8e127268a79@nixpkgs.nixlore.dev>
References: <290920@nixpkgs.nixlore.dev> <290920.patch.c8e127268a79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290920#discussion_r1615148520
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/trace-cmd/kernelshark.nix b/pkgs/os-specific/linux/trace-cmd/kernelshark.nix
> @@ -1,22 +1,22 @@
> [...]
>  
>    outputs = [ "out" ];
>  
> -  nativeBuildInputs = [ pkg-config cmake ];
> +  nativeBuildInputs = [ pkg-config cmake wrapQtAppsHook ];
>  
> -  buildInputs = [ qtbase json_c mesa_glu freeglut libtraceevent libtracefs trace-cmd ];
> +  buildInputs = [ qtbase qtscxml json_c mesa_glu freeglut libtraceevent libtracefs trace-cmd ];

Qt 6 apps require qtwayland as a build input to support the wayland platform plugin.

```suggestion
  buildInputs = [ qtbase qtscxml qtwayland json_c mesa_glu freeglut libtraceevent libtracefs trace-cmd ];
```
