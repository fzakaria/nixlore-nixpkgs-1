From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Mon, 26 May 2025 19:44:31 +0000
Message-ID: <410912.rc2107799641@nixpkgs.nixlore.dev>
In-Reply-To: <410912.rc2107669499@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev> <410912.rc2107669499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#discussion_r2107799641
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -106,121 +93,64 @@ let
> [...]
> +    else if isDerivation v then
> +      # when encountering a derivation, just use the output path instead of looping over it like a regular attrs
> +      toOption indent n v
> +    else if isAttrs v then
> +      let
> +        # Use the first component of the attr name as the section type, and the
> +        # rest if present as the section name
> +        splits = lib.elemAt (lib.elemAt (lib.split "^([^ ]+)( +(.+))?$" n) 1);

first of all: i'm going to remove this logic at line 120 & do the regex splitting at line 330, currently it's duped cuz I forgot to remove the upper lines.

> Yes it's equivalent. I just prefer an implementation that doesn't split then concat the name part.

oh wait you mean this line?

```
${if sectionName == null then "" else "${removePrefix " " sectionName} "}
```

@2xsaiko suggested the following somewhere:

```nix
        sectionType = v.section.type;
        sectionName = v.section.name;
        sectionTitle = concatStringsSep " " (
          filter (s: s != null) [
            sectionType
            sectionName
          ]
        );
```

which is way cleaner indeed
