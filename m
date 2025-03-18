From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] slepc: init at 3.22.2
Date: Tue, 18 Mar 2025 12:01:35 +0000
Message-ID: <389678.rc2000893721@nixpkgs.nixlore.dev>
In-Reply-To: <389678.patch.faab78f8d716@nixpkgs.nixlore.dev>
References: <389678@nixpkgs.nixlore.dev> <389678.patch.faab78f8d716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389678#discussion_r2000893721
X-GitHub-Login: doronbehar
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

If you have it available, it'd be nice to get a small quote from the build error. Alternatively, perhaps upstream is aware of this incompatibility, and would have liked to be notified? A comment of any kind is desired here.
