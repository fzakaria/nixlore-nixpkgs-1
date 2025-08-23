From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {serious-sam-classic,serious-sam-classic-vulkan}: init at 1.10.7
Date: Sat, 23 Aug 2025 09:30:17 +0000
Message-ID: <359187.rc2295525692@nixpkgs.nixlore.dev>
In-Reply-To: <359187.rc2193532753@nixpkgs.nixlore.dev>
References: <359187@nixpkgs.nixlore.dev> <359187.rc2193532753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359187#discussion_r2295525692
X-GitHub-Login: TheBrainScrambler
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

Sorry for the late reply. There was no particular reason for it, I just picked one. I probably chose `--prefix` because the examples of `wrapProgram` usages that I've found were using that
