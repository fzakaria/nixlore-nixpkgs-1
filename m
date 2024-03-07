From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: add guiPasswordFile option
Date: Thu, 07 Mar 2024 20:23:25 +0000
Message-ID: <290485.rc1516773996@nixpkgs.nixlore.dev>
In-Reply-To: <290485.patch.61015ad8032c@nixpkgs.nixlore.dev>
References: <290485@nixpkgs.nixlore.dev> <290485.patch.61015ad8032c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290485#discussion_r1516773996
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -141,7 +141,14 @@ let
> [...]
> +  ''
> +  +
> +  (if cfg.guiPasswordFile != null then ''
> +     pw_bcrypt=$(${pkgs.mkpasswd}/bin/mkpasswd -m bcrypt $(<${cfg.guiPasswordFile })) \
> +     curl -X PATCH --variable '%pw_bcrypt' --expand-json '{ "password": "{{pw_bcrypt}}" }' \
> +     ${curlAddressArgs "/rest/config/gui"}
> +  '' else "")
> +  );

```suggestion
  '' +
  (lib.optionalString cfg.guiPasswordFile != null ''
     pw_bcrypt=$(${pkgs.mkpasswd}/bin/mkpasswd -m bcrypt $(<${cfg.guiPasswordFile })) \
     curl -X PATCH --variable '%pw_bcrypt' --expand-json '{ "password": "{{pw_bcrypt}}" }' \
     ${curlAddressArgs "/rest/config/gui"}
  '')
  );
```
