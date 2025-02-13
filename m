From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kerberos_server: add the "get-keys" ACL permission
Date: Thu, 13 Feb 2025 23:42:27 +0000
Message-ID: <337306.rc1955356697@nixpkgs.nixlore.dev>
In-Reply-To: <337306.patch.f500ae084a09@nixpkgs.nixlore.dev>
References: <337306@nixpkgs.nixlore.dev> <337306.patch.f500ae084a09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337306#discussion_r1955356697
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/krb5/krb5-conf-format.nix b/nixos/modules/security/krb5/krb5-conf-format.nix
> @@ -62,15 +62,24 @@ rec {
> [...]
>                "add"
>                "cpw"
>                "delete"
> +              "get-keys"
>                "get"
>                "list"
>                "modify"
>              ])) (enum [ "all" ]);

```suggestion
            type = coercedTo str singleton (listOf (enum [
              "all"
              "add"
              "cpw"
              "delete"
              "get-keys"
              "get"
              "list"
              "modify"
            ]));
```

This is getting a mess with "all" being in two places now, I would write this or something similar and then have an assertion that "all" isn't combinable with the others except for get-keys.

Or maybe just silently/with a warning drop the other values if "all" is in the list.
