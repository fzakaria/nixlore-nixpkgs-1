From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastqc: init at 0.12.1
Date: Wed, 27 Mar 2024 23:48:36 +0000
Message-ID: <294891.rc1542159290@nixpkgs.nixlore.dev>
In-Reply-To: <294891.rc1528768812@nixpkgs.nixlore.dev>
References: <294891@nixpkgs.nixlore.dev> <294891.rc1528768812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294891#discussion_r1542159290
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

OK, thanks for checking.
