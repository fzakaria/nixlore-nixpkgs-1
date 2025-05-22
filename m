From: "0n-s" <0n-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i18n: Re-add special handling of LANGUAGE
Date: Thu, 22 May 2025 17:43:59 +0000
Message-ID: <409777.rc2103098295@nixpkgs.nixlore.dev>
In-Reply-To: <409777.rc2102719092@nixpkgs.nixlore.dev>
References: <409777@nixpkgs.nixlore.dev> <409777.rc2102719092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409777#discussion_r2103098295
X-GitHub-Login: 0n-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/i18n.nix b/nixos/modules/config/i18n.nix
> @@ -92,6 +94,14 @@ in
> [...]
> +
> +          Note that if a `LANGUAGE` key is used in this option, it is ignored
> +          when computing the locales required to be installed, because the
> +          possible values of this key are more diverse and flexible then the
> +          others. See also:
> +
> +          - https://www.gnu.org/software/gettext/manual/html_node/The-LANGUAGE-variable.html
> +          - https://www.gnu.org/software/gettext/manual/html_node/Charset-conversion.html

The second link isn’t even really a reason why LANGUAGE is unprocessed, since if the issue of obsolete catalog names (as pointed out in https://github.com/NixOS/nixpkgs/issues/409306) didn’t matter, LANGUAGE could very well be processed rather trivially, so in that sense it also isn’t really relevant.
