From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/privatebin: init module & privatebin: init at 1.7.4
Date: Tue, 24 Sep 2024 14:21:08 +0000
Message-ID: <344014.rc1773453082@nixpkgs.nixlore.dev>
In-Reply-To: <344014.rc1773439254@nixpkgs.nixlore.dev>
References: <344014@nixpkgs.nixlore.dev> <344014.rc1773439254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344014#discussion_r1773453082
X-GitHub-Login: savyajha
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

Good question. Let me test it out.

I'm personally not in favour, though, because I think it makes the configuration less declarative. If I have root on `tmpfs` and I rely on uids to keep my users/groups aligned with filesystem permissions, I will have to preserve the state of `/etc/passwd`, `/etc/group` and `/etc/shadow` for `DynamicUser` to work properly.
