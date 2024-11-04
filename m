From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinentry-kwallet: init at 3.03, kwalletcli: autoformat
Date: Mon, 04 Nov 2024 22:07:05 +0000
Message-ID: <344299.rc1828451856@nixpkgs.nixlore.dev>
In-Reply-To: <344299.patch.ec1df1448a4e@nixpkgs.nixlore.dev>
References: <344299@nixpkgs.nixlore.dev> <344299.patch.ec1df1448a4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344299#discussion_r1828451856
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pinentry-kwallet/package.nix b/pkgs/by-name/pi/pinentry-kwallet/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    description = "Pinentry program for GnuPG that uses KWallet to store passphrases";
> +    longDescription = ''
> +      pinentry-kwallet is a pinentry program for GnuPG that uses KWallet to store passphrases.
> +      This allows automatically unlocking GnuPG keys on login. This package is a thin wrapper
> +      that symlinks to the pinentry-kwallet binary in the kwalletcli package to make it compatible
> +      with the `programs.gnupg.agent.pinentryPackage` option in NixOS.
> +    '';
> +    mainProgram = "pinentry-kwallet";

Note to others: this meta value is why another package is required. The module will execute the mainProgram as pinentry.
