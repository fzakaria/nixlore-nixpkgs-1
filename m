From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] desk-exec: init at 1.0.2
Date: Fri, 22 Nov 2024 06:03:38 +0000
Message-ID: <356280.rc1853330693@nixpkgs.nixlore.dev>
In-Reply-To: <356280.rc1853068462@nixpkgs.nixlore.dev>
References: <356280@nixpkgs.nixlore.dev> <356280.rc1853068462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356280#discussion_r1853330693
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/desk-exec/package.nix b/pkgs/by-name/de/desk-exec/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  cargoHash = "sha256-pK1WDtGkpPZgFwEm59TqoH7EkKPQivNuvsiOG0dbum4=";
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = ''
> +    pushd target/${stdenv.hostPlatform.config}/release/dist
> +      installShellCompletion desk-exec.{bash,fish}

> Did you forget to push?

[I don't think so?](https://github.com/NixOS/nixpkgs/compare/35a69d80341335316ae4dfd81d046c1b9a556150..14201d3a9d46f2b4362fe5ad3b08053830c25fd7) `installShellCompletion _desk-exec` installs the completion for ZSH. `_desk-exec` is what ZSH expects and is what desk-exec produces on build. `installShellCompletion` has the ability to convert a `desk-exec.zsh` into `_desk-exec` automatically but changing the completions format would require me to update the completions everywhere else I have desk-exec packaged so I did not find changing it to be worth while. However, if `desk-exec.zsh` is preferred in Nixpkgs I would be okay with updating the completions :)
