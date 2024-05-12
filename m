From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cyrus-imapd: init at 3.8.2
Date: Sun, 12 May 2024 20:48:35 +0000
Message-ID: <305538.rc1597711596@nixpkgs.nixlore.dev>
In-Reply-To: <305538.rc1597567989@nixpkgs.nixlore.dev>
References: <305538@nixpkgs.nixlore.dev> <305538.rc1597567989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305538#discussion_r1597711596
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/cyrus-imap.nix b/nixos/modules/services/mail/cyrus-imap.nix
> @@ -0,0 +1,366 @@
> [...]
> +      type = nullOr str;
> +      default = null;
> +      description = "File containing the private key belonging to the global server certificate.";
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    users.users.cyrus = optionalAttrs (cfg.user == "cyrus") {

Common practice seems to be a bit all over the place. For example, `appvm` creates the user with the name that's been given, `zitadel` does the same thing as you do here and only creates the user and group if the name is set to `zitadel`, and `tomcat` unconditionally creates a user and group both named `tomcat`.

Personally, I still think the implicit behavior of creating a user/group like this kind of weird, and I think either one of these two options could be viable:
- Default the user and group options to `null`, and the default user and group are only created of the options are null;
- Set the default user and group with the given name, but make it `mkDefault` so that downstream users can override them if they want to.
