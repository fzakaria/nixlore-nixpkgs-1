From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: move Kerberos support into a dedicated package
Date: Fri, 12 Apr 2024 07:36:42 +0000
Message-ID: <302688.rc1562153546@nixpkgs.nixlore.dev>
In-Reply-To: <302688.patch.9a45929ac7fb@nixpkgs.nixlore.dev>
References: <302688@nixpkgs.nixlore.dev> <302688.patch.9a45929ac7fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302688#discussion_r1562153546
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -385,6 +385,20 @@ in
>                  Specifies whether keyboard-interactive authentication is allowed.
>                '';
>              };
> +            KerberosAuthentication = mkOption {

Consider using `mkEnableOption` for this, e.g.

```
KerberosAuthentication = mkEnableOption "Kerberos KDC for PasswordAuthentication"
```

https://ryantm.github.io/nixpkgs/functions/library/options/#function-library-lib.options.mkEnableOption
