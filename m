From: "senseab" <senseab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crproxy: init module crproxy
Date: Mon, 30 Dec 2024 09:10:58 +0000
Message-ID: <356098.rc1899399135@nixpkgs.nixlore.dev>
In-Reply-To: <356098.rc1899201067@nixpkgs.nixlore.dev>
References: <356098@nixpkgs.nixlore.dev> <356098.rc1899201067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356098#discussion_r1899399135
X-GitHub-Login: senseab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/crproxy.nix b/nixos/modules/services/networking/crproxy.nix
> @@ -0,0 +1,166 @@
> [...]
> +
> +    userpass = mkOption {
> +      default = [ ];
> +      example = literalExpression ''
> +        [ "user@pwd@host" ]
> +      '';
> +      type = types.listOf types.str;
> +      description = "host and username and password -u user:pwd@host";

see https://github.com/DaoCloud/crproxy/blob/e9aed8ed79a6e3435f87895fe98b91918acee464/cmd/crproxy/main.go#L84

it's a list that for some container registries need login

eg.
```nix
services.crproxy.userpass = [
  "user1:password@docker.io"
  "user2:password@ghcr.io"
];
```
