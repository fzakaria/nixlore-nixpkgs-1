From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: move Kerberos support into a dedicated package
Date: Fri, 12 Apr 2024 07:41:34 +0000
Message-ID: <302688.rc1562158998@nixpkgs.nixlore.dev>
In-Reply-To: <302688.patch.9a45929ac7fb@nixpkgs.nixlore.dev>
References: <302688@nixpkgs.nixlore.dev> <302688.patch.9a45929ac7fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302688#discussion_r1562158998
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -385,6 +385,20 @@ in
> [...]
> +            KerberosAuthentication = mkOption {
> +              type = types.bool;
> +              default = false;
> +              description = lib.mdDoc ''
> +                Specifies whether the password provided by the user for PasswordAuthentication will be validated through the Kerberos KDC.
> +              '';
> +            };
> +            GSSAPIAuthentication = mkOption {

Consider using `mkEnableOption` as above.
