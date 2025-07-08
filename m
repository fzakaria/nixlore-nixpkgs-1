From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {serious-sam-classic,serious-sam-classic-vulkan}: init at 1.10.7
Date: Tue, 08 Jul 2025 22:22:32 +0000
Message-ID: <359187.rc2193532753@nixpkgs.nixlore.dev>
In-Reply-To: <359187.patch.5402fdb258c0@nixpkgs.nixlore.dev>
References: <359187@nixpkgs.nixlore.dev> <359187.patch.5402fdb258c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359187#discussion_r2193532753
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/serious-sam-classic/package.nix b/pkgs/by-name/se/serious-sam-classic/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +    libogg
> +    libvorbis
> +  ];
> +
> +  # I've tried to use patchelf --add-needed and --add-rpath with libvorbis, didn't work
> +  postInstall = ''
> +    wrapProgram $out/bin/serioussam --suffix LD_LIBRARY_PATH : ${libvorbis}/lib
> +    wrapProgram $out/bin/serioussamse --suffix LD_LIBRARY_PATH : ${libvorbis}/lib

This was just copied from #276467. @TheBrainScrambler, do you remember? But equally, why `--prefix`? I guess it might save some microseconds at startup, but is that the only reason to use it? I'm fine keeping it or changing it :shrug:.
