From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tritty: init at 1.0+12
Date: Fri, 16 Feb 2024 09:16:04 +0000
Message-ID: <289098.rc1492174123@nixpkgs.nixlore.dev>
In-Reply-To: <289098.rc1491927240@nixpkgs.nixlore.dev>
References: <289098@nixpkgs.nixlore.dev> <289098.rc1491927240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289098#discussion_r1492174123
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tritty/package.nix b/pkgs/by-name/tr/tritty/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +      tritty ("trickle tty") spawns an interactive subterminal with very low throughput. It simulates the experience of using a terminal over a slow connection.
> +
> +      This is useful for testing the robustness and efficiency of terminal applications. It can uncover problems such as excessive redraws of progress bars, or other inefficient use of the terminal.
> +
> +      Note that upstream names the package "trickle", but that name was already taken by another package in Nixpkgs.
> +    '';
> +    # Arguably upstream would pick trickle as the main program, but we can't name it that; see longDescription.
> +    # So we pick tritty as the main program instead, for a consistent experience.

I'd like to have a shared file, because these programs are distributed together and built in the same kind of environment, but unfortunately the by-name rules don't allow that. I guess I could define one as an override of the other.

I believe this is a case where the rules are counterproductive. wdyt @infinisil?
