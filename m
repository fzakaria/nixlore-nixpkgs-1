From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/suwayomi-server: init at 0.7.0
Date: Fri, 19 Jan 2024 01:28:30 +0000
Message-ID: <281871.rc1458174651@nixpkgs.nixlore.dev>
In-Reply-To: <281871.patch.4133bb1bb082@nixpkgs.nixlore.dev>
References: <281871@nixpkgs.nixlore.dev> <281871.patch.4133bb1bb082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281871#discussion_r1458174651
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/suwayomi-server.nix b/nixos/modules/services/web-apps/suwayomi-server.nix
> @@ -0,0 +1,260 @@
> [...]
> +            attrType = builtins.typeOf attr;
> +          in
> +          if builtins.elem attrType [ "string" "path" "int" "float" ]
> +          then ''"${toString attr}"''
> +          else if attrType == "bool"
> +          then lib.boolToString attr
> +          else if attrType == "list"
> +          then "[\n${lib.strings.concatStringsSep ",\n" (map toHOCON attr)}]"

There actually exists a very specialized function for this exact thing

```suggestion
          then "[\n${lib.concatMapStringsSep ",\n" toHOCON attr}]"
```
