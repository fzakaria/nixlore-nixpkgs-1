From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastqc: init at 0.12.1
Date: Mon, 11 Mar 2024 09:09:59 +0000
Message-ID: <294891.rc1519360230@nixpkgs.nixlore.dev>
In-Reply-To: <294891.patch.00af52229ec3@nixpkgs.nixlore.dev>
References: <294891@nixpkgs.nixlore.dev> <294891.patch.00af52229ec3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294891#discussion_r1519360230
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastqc/package.nix b/pkgs/by-name/fa/fastqc/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    mkdir -p $out/share/{applications,icons}
> +    # Freedesktop doesn't support windows ICO files. Use imagemagick to convert it to PNG
> +    convert $out/FastQC/fastqc_icon.ico $out/share/icons/fastqc.png
> +
> +    runHook postInstall
> +  '';
> +
> +  fixupPhase = ''

```suggestion
  preFixup = ''
```
