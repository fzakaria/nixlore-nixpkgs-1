From: "peterablehmann" <peterablehmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/routinator: init module
Date: Sat, 08 Feb 2025 19:37:39 +0000
Message-ID: <380046.rc1947935174@nixpkgs.nixlore.dev>
In-Reply-To: <380046.rc1947834156@nixpkgs.nixlore.dev>
References: <380046@nixpkgs.nixlore.dev> <380046.rc1947834156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380046#discussion_r1947935174
X-GitHub-Login: peterablehmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/routinator.nix b/nixos/modules/services/networking/routinator.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +    users.users.routinator = {
> +      createHome = true;
> +      isSystemUser = true;
> +      home = "/var/lib/routinator";
> +      group = "routinator";
> +    };
> +    users.groups.routinator = { };

No it does not. This was from my starting point where I deployed it without a config file. Then the default state directory is `$HOME`. But with a config file this is no longer needed.
