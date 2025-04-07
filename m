From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rundeck: init
Date: Mon, 07 Apr 2025 09:37:41 +0000
Message-ID: <375846.rc2030864089@nixpkgs.nixlore.dev>
In-Reply-To: <375846.patch.ea9083e1572b@nixpkgs.nixlore.dev>
References: <375846@nixpkgs.nixlore.dev> <375846.patch.ea9083e1572b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375846#discussion_r2030864089
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/rundeck.nix b/nixos/tests/rundeck.nix
> @@ -0,0 +1,139 @@
> [...]
> +      defaultConf.succeed("test -f /etc/rundeck/rundeck-config.properties")
> +      defaultConf.succeed("test -f /etc/rundeck/framework.properties")
> +      defaultConf.succeed("test -f /etc/rundeck/realm.properties")
> +
> +      defaultConf.succeed("stat -c '%U:%G' /var/lib/rundeck | grep -q 'rundeck:rundeck'")
> +
> +      defaultConf.succeed("test -f /var/lib/rundeck/.ssh/id_rsa")
> +      defaultConf.succeed("test -f /var/lib/rundeck/.ssh/id_rsa.pub")

Testing for all files can be very fragile on updates. I wouldn't test on that.
