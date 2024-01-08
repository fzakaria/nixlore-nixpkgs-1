From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unrar-free: init at 0.1.3
Date: Mon, 08 Jan 2024 20:50:50 +0000
Message-ID: <279653.rc1445315757@nixpkgs.nixlore.dev>
In-Reply-To: <279653.patch.3ac4ef0dead3@nixpkgs.nixlore.dev>
References: <279653@nixpkgs.nixlore.dev> <279653.patch.3ac4ef0dead3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279653#discussion_r1445315757
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unrar-free/package.nix b/pkgs/by-name/un/unrar-free/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +      special care has been taken to ensure it meets most user's needs.
> +    '';
> +    homepage = "https://gitlab.com/bgermann/unrar-free";
> +    license = lib.licenses.gpl2Plus;
> +    mainProgram = "unrar";
> +    maintainers = with lib.maintainers; [ thiagokokada ];
> +    platforms = lib.platforms.unix;
> +    broken = stdenv.isDarwin;

It doesn't build on BSDs, and even worse, I doubt it will build on Alpine: https://www.gnu.org/software/gnulib/manual/html_node/error_002eh.html
