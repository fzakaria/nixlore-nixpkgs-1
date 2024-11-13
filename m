From: "Binary-Eater" <Binary-Eater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] globalprotect-openconnect_2: init at 2.3.9
Date: Wed, 13 Nov 2024 20:44:35 +0000
Message-ID: <350777.rc1841136403@nixpkgs.nixlore.dev>
In-Reply-To: <350777.rc1841126494@nixpkgs.nixlore.dev>
References: <350777@nixpkgs.nixlore.dev> <350777.rc1841126494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350777#discussion_r1841136403
X-GitHub-Login: Binary-Eater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/globalprotect-openconnect_2/package.nix b/pkgs/by-name/gl/globalprotect-openconnect_2/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +      substituteInPlace crates/gpapi/src/lib.rs \
> +        ${lib.strings.concatStringsSep " " replacements}
> +    '';
> +
> +  postInstall =
> +    ''
> +      mkdir -p $out/share/applications/
> +      cp packaging/files/usr/share/applications/gpgui.desktop $out/share/applications/gpgui.desktop

Thanks for sharing #308324. I agree with the notions there.
