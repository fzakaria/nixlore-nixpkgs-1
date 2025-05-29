From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Thu, 29 May 2025 18:33:48 +0000
Message-ID: <410912.rc2114528196@nixpkgs.nixlore.dev>
In-Reply-To: <410912.rc2114359276@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev> <410912.rc2114359276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#discussion_r2114528196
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

Do you mean a conflict with a dovecot section? The 'all settings' page of dovecot (https://doc.dovecot.org/2.4.0/core/summaries/settings.html) does not list anything with the word 'section' in it - regardless, I'm not against prefixing this with an underscore tbh

- clear distinction from other option - `_section` is not a dovecot setting, but an option related to the NixOS module
- you can use this module without ever using `section` and not miss out on anything - it's there for those who want to do something with it, but I cannot think of any option for which the use of `section` is required
- avoid any potential future naming conflict, dovecot adding an option named `_section` is even less unlikely than `section`

cc @2xsaiko since you also chimed in on a similar discussion in #401565
