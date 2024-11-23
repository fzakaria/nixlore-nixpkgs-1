From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/alist: init
Date: Sat, 23 Nov 2024 09:29:46 +0000
Message-ID: <355716.rc1855158176@nixpkgs.nixlore.dev>
In-Reply-To: <355716.rc1842095560@nixpkgs.nixlore.dev>
References: <355716@nixpkgs.nixlore.dev> <355716.rc1842095560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355716#discussion_r1855158176
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/alist.nix b/nixos/modules/services/web-apps/alist.nix
> @@ -0,0 +1,297 @@
> [...]
> +        type = lib.types.submodule {
> +          freeformType = settingsFormat.type;
> +          options = {
> +            jwt_secret = lib.mkOption {
> +              type = lib.types.attrsOf lib.types.path;
> +              example = lib.literalExpression ''
> +                {
> +                  _secret = "/run/agenix/alist-jwt";

@Moraxyc I think if you prefer strings as paths, there's no need to use `lib.literalExpression`, you can simply do `example = {_secret = ...;}`, like in  https://github.com/NixOS/nixpkgs/blob/66af7da8a6962c0ccfc42e7271e55bba7ef29a60/nixos/modules/services/web-apps/akkoma.nix#L573

Also, don't forget about `password.example`.
