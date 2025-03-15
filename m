From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Sat, 15 Mar 2025 16:31:56 +0000
Message-ID: <388463.rc1997045254@nixpkgs.nixlore.dev>
In-Reply-To: <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r1997045254
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -35,6 +45,65 @@ let
> [...]
> +  # and everywhere else we need 'section_name foobar {}', e.g. 'service submission { [...] }'
> +  startAttrSet =
> +    p: n:
> +    builtins.any (s: s == n) [
> +      "import_environment"
> +      "mail_attribute"
> +      "mail_plugins"
> +      "ssl_server"

What is the significance of this list?
