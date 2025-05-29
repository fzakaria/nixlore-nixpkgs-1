From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Thu, 29 May 2025 18:56:14 +0000
Message-ID: <410912.rc2114563049@nixpkgs.nixlore.dev>
In-Reply-To: <410912.rc2114359276@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev> <410912.rc2114359276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#discussion_r2114563049
X-GitHub-Login: MattSturgeon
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

> Do you mean a conflict with a dovecot section?

Doesn't the current `section` attr sit alongside the freeform "contents" of the section?

Effectively:

```nix
sectionBody =
  freeformAttrs
  // {
    section = {
      name = "";
      type = "";
    };
  };
```

?

So it's more an option _within_ a section that I'm concerned about, however that could also be a nested section I guess.
