From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yt-dlp: use fetchFromGitHub, use `nix-update-script`, generate manpages with pandoc
Date: Fri, 04 Jul 2025 10:29:20 +0000
Message-ID: <421372.rc2184992611@nixpkgs.nixlore.dev>
In-Reply-To: <421372.patch.182bc1e5f931@nixpkgs.nixlore.dev>
References: <421372@nixpkgs.nixlore.dev> <421372.patch.182bc1e5f931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421372#discussion_r2184992611
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/yt-dlp/package.nix b/pkgs/by-name/yt/yt-dlp/package.nix
> @@ -68,21 +89,25 @@ python3Packages.buildPythonApplication rec {
> [...]
> -  postInstall = lib.optionalString withAlias ''
> -    ln -s "$out/bin/yt-dlp" "$out/bin/youtube-dl"
> +  postInstall = ''
> +    install -Dm644 yt-dlp.1 $out/share/man/man1/yt-dlp.1
> +
> +    install -Dm644 completions/bash/yt-dlp $out/share/bash-completion/completions/yt-dlp
> +    install -Dm644 completions/zsh/_yt-dlp $out/share/zsh/site-functions/_yt-dlp
> +    install -Dm644 completions/fish/yt-dlp.fish $out/share/fish/vendor_completions.d/yt-dlp.fish

```suggestion
    installManPage yt-dlp.1

    installShellCompletion yt-dlp \
      --bash completions/bash/yt-dlp \
      --fish completions/fish/yt-dlp.fishdlp.fish \
      --zsh completions/zsh/_yt-dlp
```
