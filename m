From: "senseab" <senseab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crproxy: init module crproxy
Date: Mon, 30 Dec 2024 09:05:58 +0000
Message-ID: <356098.rc1899396121@nixpkgs.nixlore.dev>
In-Reply-To: <356098.rc1899201075@nixpkgs.nixlore.dev>
References: <356098@nixpkgs.nixlore.dev> <356098.rc1899201075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356098#discussion_r1899396121
X-GitHub-Login: senseab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/crproxy.nix b/nixos/modules/services/networking/crproxy.nix
> @@ -0,0 +1,166 @@
> [...]
> +      type = types.listOf types.str;
> +      description = "host and username and password -u user:pwd@host";
> +    };
> +
> +    allowHostList = mkOption {
> +      default = [ ];
> +      type = types.listOf types.str;
> +      description = "allow host list";

See https://github.com/DaoCloud/crproxy/blob/e9aed8ed79a6e3435f87895fe98b91918acee464/cmd/crproxy/main.go#L91

It's a list that which hosts can access this service.

eg.
```nix
services.crproxy.allowHostList = [
  "192.168.1.1"
  "10.233.233.233"
  # or some ip
];
```
