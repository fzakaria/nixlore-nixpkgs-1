From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] oncall: init at 2.1.7; nixos/oncall: init
Date: Thu, 10 Apr 2025 16:06:11 +0000
Message-ID: <388723.rc2037766062@nixpkgs.nixlore.dev>
In-Reply-To: <388723.rc2031880839@nixpkgs.nixlore.dev>
References: <388723@nixpkgs.nixlore.dev> <388723.rc2031880839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388723#discussion_r2037766062
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/oncall.nix b/nixos/modules/services/web-apps/oncall.nix
> @@ -0,0 +1,186 @@
> [...]
> +        auth.debug = lib.mkDefault false;
> +      })
> +    ];
> +
> +    services.uwsgi = {
> +      enable = true;
> +      plugins = [ "python3" ];
> +      package = lib.mkForce (

Hm this seems tricks, without mkForce I get this error:
```
       error: The option `nodes.machine.services.uwsgi.package' is defined multiple times while it's expected to be unique.

       Definition values:
       - In `/nix/store/w21278iz7a0vrsdaznkzj0y5sms1ql76-source/nixos/modules/services/web-servers/uwsgi.nix': <derivation uwsgi-2.0.28>
       - In `/nix/store/w21278iz7a0vrsdaznkzj0y5sms1ql76-source/nixos/modules/services/web-apps/oncall.nix': <derivation uwsgi-2.0.28>
       Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.
```
