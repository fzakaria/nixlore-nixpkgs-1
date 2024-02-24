From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ophcrack-cli: init at 3.8.0
Date: Sat, 24 Feb 2024 21:13:16 +0000
Message-ID: <290113.rc1501698638@nixpkgs.nixlore.dev>
In-Reply-To: <290113.patch.0fee8b9f9f6f@nixpkgs.nixlore.dev>
References: <290113@nixpkgs.nixlore.dev> <290113.patch.0fee8b9f9f6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290113#discussion_r1501698638
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/ophcrack-cli/package.nix b/pkgs/by-name/op/ophcrack-cli/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    mv $out/bin/ophcrack $out/bin/ophcrack-cli
> +  '';
> +
> +  meta = with lib; {
> +    description = "Password crack based on the faster time-memory trade-off. With MySQL and Cisco PIX Algorithm patches";
> +    homepage = "https://ophcrack.sourceforge.io";
> +    changelog = "https://salsa.debian.org/pkg-security-team/ophcrack/-/blob/${src.rev}/ChangeLog";
> +    license = with licenses; [ openssl gpl2Only ];

`openssl` is not a license, but refers to actual openssl derivation

`derivation 'ophcrack-3.8.0-3' has invalid meta attribute 'license'`
