From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netdata: fix permissions for some collectors
Date: Fri, 06 Sep 2024 12:28:23 +0000
Message-ID: <340073.rc1747042757@nixpkgs.nixlore.dev>
In-Reply-To: <340073.patch.b4bcec16a007@nixpkgs.nixlore.dev>
References: <340073@nixpkgs.nixlore.dev> <340073.patch.b4bcec16a007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340073#discussion_r1747042757
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
> @@ -398,6 +449,14 @@ in {
> [...]
>        };
> +    } // optionalAttrs (cfg.package.withNdsudo) {
> +      "ndsudo" = {
> +        source = "${cfg.package}/libexec/netdata/plugins.d/ndsudo.org";
> +        setuid = true;
> +        owner = "root";
> +        group = cfg.group;
> +        permissions = "u+rx,g+x,o-rwx";

Not sure about these, I just copied those from other plugins. Let me know if this is too much.
