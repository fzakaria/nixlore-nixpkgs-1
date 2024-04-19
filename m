From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/devpi-server: init
Date: Fri, 19 Apr 2024 17:10:46 +0000
Message-ID: <305286.rc1572678527@nixpkgs.nixlore.dev>
In-Reply-To: <305286.patch.52e0ad744d55@nixpkgs.nixlore.dev>
References: <305286@nixpkgs.nixlore.dev> <305286.patch.52e0ad744d55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305286#discussion_r1572678527
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/devpi-server.nix b/nixos/modules/services/misc/devpi-server.nix
> @@ -0,0 +1,125 @@
> [...]
> +      default = false;
> +      description = "Opens the port used by the firewall.";
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +
> +    systemd.services.devpi-server = {

```suggestion
    systemd.services.devpi-server = {
      description = "devpi PyPI-compatible server";
      documentation = [ "https://devpi.net/docs/devpi/devpi/stable/+d/index.html" ];
```

We can also improve the SystemD service with some description, documentation.
And also some SystemD hardenings like the Debian team has done.

See https://salsa.debian.org/python-team/packages/devpi-server/-/blob/debian/master/debian/devpi-server.service

What do you think?
