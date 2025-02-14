From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kerberos_server: add the "get-keys" ACL permission
Date: Fri, 14 Feb 2025 17:12:37 +0000
Message-ID: <337306.rc1956480019@nixpkgs.nixlore.dev>
In-Reply-To: <337306.rc1955356697@nixpkgs.nixlore.dev>
References: <337306@nixpkgs.nixlore.dev> <337306.rc1955356697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337306#discussion_r1956480019
X-GitHub-Login: nessdoor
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

I think I will write an assertion that checks for any combination involving "all" and anything else that is not "get-keys". I feel it's the simplest and clearest option.
