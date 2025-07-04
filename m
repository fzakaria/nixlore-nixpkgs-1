From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yt-dlp: use fetchFromGitHub, use `nix-update-script`, generate manpages with pandoc
Date: Fri, 04 Jul 2025 10:28:30 +0000
Message-ID: <421372.rc2184991012@nixpkgs.nixlore.dev>
In-Reply-To: <421372.patch.182bc1e5f931@nixpkgs.nixlore.dev>
References: <421372@nixpkgs.nixlore.dev> <421372.patch.182bc1e5f931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421372#discussion_r2184991012
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/yt-dlp/package.nix b/pkgs/by-name/yt/yt-dlp/package.nix
> @@ -68,21 +89,25 @@ python3Packages.buildPythonApplication rec {
> [...]
> +
> +    install -Dm644 README.txt $out/share/doc/yt-dlp/README.txt
> +    install -Dm644 Changelog.md $out/share/doc/yt-dlp/Changelog.md
> +
> +    ${lib.optionalString withAlias ''
> +      ln -s "$out/bin/yt-dlp" "$out/bin/youtube-dl"
> +    ''}
>    '';

```suggestion
  '' + lib.optionalString withAlias ''
    ln -s "$out/bin/yt-dlp" "$out/bin/youtube-dl"
  '';
```
