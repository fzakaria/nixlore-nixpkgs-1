From: "scriptod911" <scriptod911@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedownloadmanager: init at 6.26.1.6177
Date: Sat, 05 Apr 2025 10:30:07 +0000
Message-ID: <396271.rc2029834935@nixpkgs.nixlore.dev>
In-Reply-To: <396271.rc2029833988@nixpkgs.nixlore.dev>
References: <396271@nixpkgs.nixlore.dev> <396271.rc2029833988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396271#discussion_r2029834935
X-GitHub-Login: scriptod911
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freedownloadmanager/package.nix b/pkgs/by-name/fr/freedownloadmanager/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +    cp -r opt/freedownloadmanager/* $out/opt/${pname}/
> +    cp -r usr/share/* $out/share/
> +
> +    ln -s $out/opt/${pname}/fdm $out/bin/${pname}
> +
> +    ln -s $out/opt/${pname}/icon.png $out/share/pixmaps/${pname}.png
> +
> +    substituteInPlace $out/share/applications/freedownloadmanager.desktop \

Thanks for reviewing and for the suggestion to use desktop-file-utils!

I wasn't aware of that standard practice, so thanks for the pointer and the gilbutler example.

I'll make the following changes:

    Add desktop-file-utils to nativeBuildInputs.
    Replace the substituteInPlace call in the installPhase with the appropriate command(s) from desktop-file-utils (likely desktop-file-edit) to set the Exec and Icon keys.

I'll push the update shortly.
