From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/privatebin: init module & privatebin: init at 1.7.4
Date: Tue, 24 Sep 2024 14:13:10 +0000
Message-ID: <344014.rc1773439254@nixpkgs.nixlore.dev>
In-Reply-To: <344014.patch.22e2e02118b2@nixpkgs.nixlore.dev>
References: <344014@nixpkgs.nixlore.dev> <344014.patch.22e2e02118b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344014#discussion_r1773439254
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/privatebin.nix b/nixos/modules/services/web-apps/privatebin.nix
> @@ -0,0 +1,228 @@
> [...]
> +            group = group;
> +            mode = "0750";
> +            user = user;
> +          };
> +        });
> +
> +    users = {
> +      users = lib.mkIf (user == defaultUser) {

Is it possible to use Systemd's `dynamicUser` directive instead?
