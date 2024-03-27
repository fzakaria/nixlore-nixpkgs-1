From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-manager: 5.3.0 -> 5.4.0
Date: Wed, 27 Mar 2024 09:43:37 +0000
Message-ID: <299441.rc1540763848@nixpkgs.nixlore.dev>
In-Reply-To: <299441.rc1540753851@nixpkgs.nixlore.dev>
References: <299441@nixpkgs.nixlore.dev> <299441.rc1540753851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299441#discussion_r1540763848
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/yubikey-manager/default.nix b/pkgs/tools/misc/yubikey-manager/default.nix
> @@ -55,14 +55,14 @@ python3Packages.buildPythonPackage rec {
> [...]
>      description = "Command line tool for configuring any YubiKey over all USB transports";
>  
> -    license = licenses.bsd2;
> -    platforms = platforms.unix;
> -    maintainers = with maintainers; [ benley lassulus pinpox nickcao ];
> +    license = lib.licenses.bsd2;
> +    platforms = lib.platforms.unix;
> +    maintainers = with lib.maintainers; [ benley lassulus pinpox nickcao ];

Yes, there is, @pinpox 🙂 Among other things #299255 mentions:

> 3. Discouraging nested and toplevel `with`, especially `meta = with lib; {` which was written in nearly every package
