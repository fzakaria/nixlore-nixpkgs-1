From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] formats.envvars: init
Date: Mon, 12 Feb 2024 16:43:21 +0000
Message-ID: <287633.rc1486473842@nixpkgs.nixlore.dev>
In-Reply-To: <287633.rc1485690445@nixpkgs.nixlore.dev>
References: <287633@nixpkgs.nixlore.dev> <287633.rc1485690445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287633#discussion_r1486473842
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -473,4 +473,56 @@ rec {
> [...]
> +  envvars = {
> +    export ? false
> +  , listToStringSep ? ","
> +  , listToStringFn ? lib.concatStringsSep listToStringSep
> +  , boolToStringFn ? lib.boolToString
> +  }: {
> +    type = with lib.types; let
> +      unescapedType = addCheck (attrsOf str) (attrs: (lib.attrNames attrs) == [ "_type" "value" ] && attrs._type == "unescaped");

As well as `isAttrs attrs` then maybe?
