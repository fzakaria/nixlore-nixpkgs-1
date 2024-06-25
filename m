From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] android-studio-for-platform: init at 2023.2.1.20
Date: Tue, 25 Jun 2024 15:10:31 +0000
Message-ID: <278361.rc1653015457@nixpkgs.nixlore.dev>
In-Reply-To: <278361.patch.67c596322322@nixpkgs.nixlore.dev>
References: <278361@nixpkgs.nixlore.dev> <278361.patch.67c596322322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278361#discussion_r1653015457
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/android-studio-for-platform/common.nix b/pkgs/applications/editors/android-studio-for-platform/common.nix
> @@ -0,0 +1,195 @@
> [...]
> +
> +    dontUnpack = true;
> +
> +    # Causes the shebangs in interpreter scripts deployed to mobile devices to be patched, which Android does not understand
> +    dontPatchShebangs = true;
> +
> +    installPhase = ''
> +      dpkg -x $src .

dpkg has a hook to do this
