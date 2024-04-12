From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: move Kerberos support into a dedicated package
Date: Fri, 12 Apr 2024 07:42:15 +0000
Message-ID: <302688.rc1562159758@nixpkgs.nixlore.dev>
In-Reply-To: <302688.patch.9a45929ac7fb@nixpkgs.nixlore.dev>
References: <302688@nixpkgs.nixlore.dev> <302688.patch.9a45929ac7fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302688#discussion_r1562159758
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -690,6 +704,10 @@ in
>  
>      assertions = [{ assertion = if cfg.settings.X11Forwarding then cfgc.setXAuthLocation else true;
>                      message = "cannot enable X11 forwarding without setting xauth location";}
> +                  { assertion = ! cfg.settings.KerberosAuthentication || cfgc.package.withKerberos;
> +                    message = "cannot enable Kerberos authentication without using a package with Kerberos support";}
> +                  { assertion = ! cfg.settings.GSSAPIAuthentication || cfgc.package.withKerberos;

Consider using implies (`->`) operator, as above.
