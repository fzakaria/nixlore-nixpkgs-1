From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Sat, 15 Mar 2025 18:42:30 +0000
Message-ID: <388463.rc1997215257@nixpkgs.nixlore.dev>
In-Reply-To: <388463.rc1997045254@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.rc1997045254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r1997215257
X-GitHub-Login: Jappie3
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

my approach was basically every 2 attrsets need to be grouped together like "foo bar { baz ball { } }", \*except\* for the keys in that list... this however did not take into account the existence of unnamed sections

I just tested my code with an unnamed section and the result is atrocious lmao
