From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smoked-salmon: init at 0.9.6
Date: Mon, 14 Jul 2025 13:57:28 +0000
Message-ID: <416926.rc2205017759@nixpkgs.nixlore.dev>
In-Reply-To: <416926.patch.9c8e02a0a34e@nixpkgs.nixlore.dev>
References: <416926@nixpkgs.nixlore.dev> <416926.patch.9c8e02a0a34e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416926#discussion_r2205017759
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smoked-salmon/package.nix b/pkgs/by-name/sm/smoked-salmon/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  ];
> +
> +  makeWrapperArgs = [
> +    "--suffix"
> +    "PATH"
> +    ":"
> +    (lib.makeBinPath runtimeDeps)
> +  ];

Nope, that's definitely less readable.

I also noticed that I forgot to `inherit runtimeDeps` in `passthru`.
