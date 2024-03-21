From: "dflores1" <dflores1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastqc: init at 0.12.1
Date: Thu, 21 Mar 2024 20:10:16 +0000
Message-ID: <294891.rc1534613503@nixpkgs.nixlore.dev>
In-Reply-To: <294891.rc1528768812@nixpkgs.nixlore.dev>
References: <294891@nixpkgs.nixlore.dev> <294891.rc1528768812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294891#discussion_r1534613503
X-GitHub-Login: dflores1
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

Unfortunately, the original script doesn't use JAVA_HOME. It looks for the java interpreter binary on the PATH.

Should I then use the patchPhase to modify the script?
