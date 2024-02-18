From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] gitbutler: init at 0.10.11
Date: Sun, 18 Feb 2024 19:51:09 +0000
Message-ID: <289664.rc1493833215@nixpkgs.nixlore.dev>
In-Reply-To: <289664.patch.bbbaf5915532@nixpkgs.nixlore.dev>
References: <289664@nixpkgs.nixlore.dev> <289664.patch.bbbaf5915532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289664#discussion_r1493833215
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitbutler/package.nix b/pkgs/by-name/gi/gitbutler/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +      terminal = false;
> +      type = "Application";
> +    })
> +  ];
> +
> +  meta = gitbutler-ui.meta // {
> +    description = "A Git client for simultaneous branches on top of your existing workflow.";
> +    platforms = with lib.platforms; linux ++ darwin;

Is that an actual limitation of the program, or does it work on any platform which Rust can target (e.g: BSD)?

If the latter, don't set `meta.platforms` as `buildRustPackage` already sets it to the correct value.
