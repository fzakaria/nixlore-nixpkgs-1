From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastqc: init at 0.12.1
Date: Mon, 18 Mar 2024 15:21:31 +0000
Message-ID: <294891.rc1528768812@nixpkgs.nixlore.dev>
In-Reply-To: <294891.patch.00af52229ec3@nixpkgs.nixlore.dev>
References: <294891@nixpkgs.nixlore.dev> <294891.patch.00af52229ec3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294891#discussion_r1528768812
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastqc/package.nix b/pkgs/by-name/fa/fastqc/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    # Freedesktop doesn't support windows ICO files. Use imagemagick to convert it to PNG
> +    convert $out/FastQC/fastqc_icon.ico $out/share/icons/fastqc.png
> +
> +    runHook postInstall
> +  '';
> +
> +  preFixup = ''
> +    makeWrapper $out/FastQC/fastqc $out/bin/fastqc --prefix PATH : ${jre}/bin

```suggestion
    makeWrapper $out/FastQC/fastqc $out/bin/fastqc --set JAVA_HOME ${jre}
```
Looking at other packages, it seems common to set `JAVA_HOME`.
Besides this, LGTM.
