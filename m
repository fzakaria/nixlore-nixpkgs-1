From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gancio: init at 1.19.0
Date: Fri, 06 Sep 2024 10:09:14 +0000
Message-ID: <279011.rc1746879832@nixpkgs.nixlore.dev>
In-Reply-To: <279011.patch.f5e44554c4ef@nixpkgs.nixlore.dev>
References: <279011@nixpkgs.nixlore.dev> <279011.patch.f5e44554c4ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279011#discussion_r1746879832
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/gancio.nix b/nixos/modules/services/web-apps/gancio.nix
> @@ -0,0 +1,253 @@
> [...]
> +        "info"
> +        "warning"
> +        "error"
> +      ];
> +      default = "info";
> +    };
> +
> +    settings = lib.mkOption rec {

I dislike the option API that we expose here, as it imo introduces an unnecessary abstraction. The options `hostName`, `listenHost`, `listenPort`, `dbDialect` and `logLevel` all map pretty much one to one to `settings` values and should be just set as such.

- Afaik we don't really have a convention for a common webservice abstraction, e.g. `listenHost` is only exposed by 4 modules currently.
- Users of gancio have to engage with upstreams configuration format anyway, so its best to not abstract over it so much.
- We don't lose the ability to document options, assert conditions and types, require them to be set, provide defaults etc.

Have a look at `nixos/modules/services/networking/ssh/sshd.nix` for an example.
