From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/suwayomi-server: init at 0.7.0
Date: Thu, 18 Jan 2024 22:33:26 +0000
Message-ID: <281871.rc1458045728@nixpkgs.nixlore.dev>
In-Reply-To: <281871@nixpkgs.nixlore.dev>
References: <281871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281871#discussion_r1458045728
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/tachidesk-server.nix b/nixos/modules/services/web-apps/tachidesk-server.nix
> @@ -0,0 +1,254 @@
> [...]
> +          let
> +            attrType = builtins.typeOf attr;
> +          in
> +          if builtins.elem attrType [ "string" "path" "int" "float" ]
> +          then ''"${toString attr}"''
> +          else if attrType == "bool"
> +          then lib.boolToString attr
> +          else # attrs, list, lambda, null

Personally, I think the if else ladders are a bit easier to read when you indent the outcomes. But there's no hard requirements to style atm.

```suggestion
          if builtins.elem attrType [ "string" "path" "int" "float" ]
            then ''"${toString attr}"''
          else if attrType == "bool"
            then lib.boolToString attr
          else # attrs, list, lambda, null
```
