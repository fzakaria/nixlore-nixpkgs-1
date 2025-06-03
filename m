From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Tue, 03 Jun 2025 17:18:49 +0000
Message-ID: <410912.rc2124471818@nixpkgs.nixlore.dev>
In-Reply-To: <410912.rc2114359276@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev> <410912.rc2114359276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#discussion_r2124471818
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -272,22 +208,204 @@ let
> [...]
> +              # splits name on the first space
> +              splits = builtins.match "([^ ]+) +(.+)" name;
> +              typeDefault = if splits == null then name else builtins.elemAt splits 0;
> +              nameDefault = if splits == null then null else builtins.elemAt splits 1;
> +            in
> +            {
> +              options = {
> +                section = {

yes, section name & type sit inside the section that they apply to, alongside the value (attrs) of that section

nothing in the dovecot options list has anything related to the word 'section' currently, so it would be a precaution for potential future dovecot options or keywords named section
