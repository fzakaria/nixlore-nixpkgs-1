From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] globalprotect-openconnect_2: init at 2.3.9
Date: Wed, 13 Nov 2024 15:17:06 +0000
Message-ID: <350777.rc1840559590@nixpkgs.nixlore.dev>
In-Reply-To: <350777.patch.cf460b6c4e9f@nixpkgs.nixlore.dev>
References: <350777@nixpkgs.nixlore.dev> <350777.patch.cf460b6c4e9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350777#discussion_r1840559590
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/globalprotect-openconnect_2/gui.nix b/pkgs/by-name/gl/globalprotect-openconnect_2/gui.nix
> @@ -0,0 +1,70 @@
> [...]
> +    install -m 0755 ./bin/gpgui $out/bin/
> +    patchelf \
> +        --add-needed libappindicator3.so.1 \
> +        $out/bin/gpgui
> +    mkdir -p $out/share/
> +    cp -r share/icons/ $out/share/
> +    cp -r share/polkit-1/ $out/share/
> +  '';

We must set meta here, especially with the license
