From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cyrus-imapd: init at 3.8.2
Date: Sun, 12 May 2024 06:59:15 +0000
Message-ID: <305538.rc1597566556@nixpkgs.nixlore.dev>
In-Reply-To: <305538.patch.8d90446d39db@nixpkgs.nixlore.dev>
References: <305538@nixpkgs.nixlore.dev> <305538.patch.8d90446d39db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305538#discussion_r1597566556
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/cyrus-imap.nix b/nixos/modules/services/mail/cyrus-imap.nix
> @@ -0,0 +1,366 @@
> [...]
> +      mapAttrsToList (n: v: v) (
> +        builtins.mapAttrs (
> +          name: value:
> +          concatStringsSep " " (
> +            [ "${name}" ]
> +            ++ (mapAttrsToList (
> +              n: v:
> +              if (v != null) then

Consider using `lib.generators.toKeyValue` with a custom `mkKeyValue` parameter that handles lists. Something like this:
```nix
lib.generators.toKeyValue {
  mkKeyValue = mkKeyValueDefault {
    mkValueString = mkValueStringDefault {} (if builtins.isList v then concatStringsSep " " v else v);
  } "=";
}
```
