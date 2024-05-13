From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cyrus-imapd: init at 3.8.2
Date: Mon, 13 May 2024 03:13:46 +0000
Message-ID: <305538.rc1597820508@nixpkgs.nixlore.dev>
In-Reply-To: <305538.rc1597566556@nixpkgs.nixlore.dev>
References: <305538@nixpkgs.nixlore.dev> <305538.rc1597566556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305538#discussion_r1597820508
X-GitHub-Login: Moraxyc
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

In `lib/generators.nix`
```
  toKeyValue = {
    mkKeyValue ? mkKeyValueDefault {} "=",
    listsAsDuplicateKeys ? false,
    indent ? ""
  }:
  let mkLine = k: v: indent + mkKeyValue k v + "\n";
      mkLines = if listsAsDuplicateKeys
        then k: v: map (mkLine k) (if isList v then v else [v])
        else k: v: [ (mkLine k v) ];
  in attrs: concatStrings (concatLists (mapAttrsToList mkLines attrs));
```
`mkLine`add `\n`
