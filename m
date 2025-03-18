From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] slepc: init at 3.22.2
Date: Tue, 18 Mar 2025 12:22:22 +0000
Message-ID: <389678.rc2000928441@nixpkgs.nixlore.dev>
In-Reply-To: <389678.rc2000893721@nixpkgs.nixlore.dev>
References: <389678@nixpkgs.nixlore.dev> <389678.rc2000893721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389678#discussion_r2000928441
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slepc/package.nix b/pkgs/by-name/sl/slepc/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +    homepage = "https://slepc.upv.es";
> +    changelog = "https://gitlab.com/slepc/slepc/blob/${finalAttrs.src.tag}/CHANGELOG.md";
> +    license = with lib.licenses; [
> +      bsd2
> +    ];
> +    platforms = lib.platforms.unix;
> +    maintainers = with lib.maintainers; [ qbisi ];
> +    broken = stdenv.hostPlatform.isDarwin && withArpack;

Segmentation error in mpi test for darwin platform, no idea how to fix this, but i will put the error message here.
