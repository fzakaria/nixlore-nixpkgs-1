From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crproxy: init module crproxy
Date: Thu, 02 Jan 2025 11:40:04 +0000
Message-ID: <356098.rc1900793229@nixpkgs.nixlore.dev>
In-Reply-To: <356098.patch.e4e88dfeaf43@nixpkgs.nixlore.dev>
References: <356098@nixpkgs.nixlore.dev> <356098.patch.e4e88dfeaf43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356098#discussion_r1900793229
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/crproxy.nix b/nixos/modules/services/networking/crproxy.nix
> @@ -0,0 +1,172 @@
> [...]
> +
> +    simpleAuthUser = mkOption {
> +      type = types.listOf types.str;
> +      default = [ ];
> +      example = literalExpression ''
> +        [ "user1:password" "user2:password" ]
> +      '';
> +      description = "Simple auth user and password, which can access the crproxy. The option simpleAuth should also be enabled.";

```suggestion
      description = "Users which may access the crproxy. An empty list disables simple authentication.";
```
