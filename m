From: "justDeeevin" <justDeeevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ashell: init at 0.3.1
Date: Mon, 06 Jan 2025 07:06:19 +0000
Message-ID: <366601.rc1903752272@nixpkgs.nixlore.dev>
In-Reply-To: <366601.rc1903741870@nixpkgs.nixlore.dev>
References: <366601@nixpkgs.nixlore.dev> <366601.rc1903741870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366601#discussion_r1903752272
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/ashell/package.nix b/pkgs/by-name/as/ashell/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    pipewire
> +    libpulseaudio
> +    wayland
> +    vulkan-loader
> +  ];
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/ashell --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath libs}

This would be done via `autoPatchelfHook`, right? I haven't done this before, but that's the impression i got from reading the nixpkgs manual.
