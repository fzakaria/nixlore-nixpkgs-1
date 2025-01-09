From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourcegit: init at 2025.1
Date: Thu, 09 Jan 2025 21:15:07 +0000
Message-ID: <303865.rc1909440806@nixpkgs.nixlore.dev>
In-Reply-To: <303865.patch.c4017485fe05@nixpkgs.nixlore.dev>
References: <303865@nixpkgs.nixlore.dev> <303865.patch.c4017485fe05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303865#discussion_r1909440806
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sourcegit/package.nix b/pkgs/by-name/so/sourcegit/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +      }
> +    )
> +  '';
> +
> +  postInstall =
> +    lib.optionalString stdenv.hostPlatform.isLinux ''
> +      icns2png -x build/resources/App.icns
> +      for f in App_*x32.png; do

Why `App_*x32.png` here? Shouldn't it be `App_*.png`, else it'll only match `App_32x32.png` right?
