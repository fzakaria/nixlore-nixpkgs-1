From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/librenms: Add documentation and an option for syslog
Date: Mon, 02 Jun 2025 13:03:03 +0000
Message-ID: <410533.rc2121092895@nixpkgs.nixlore.dev>
In-Reply-To: <410533.patch.8a2252d91197@nixpkgs.nixlore.dev>
References: <410533@nixpkgs.nixlore.dev> <410533.patch.8a2252d91197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410533#discussion_r2121092895
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/librenms.md b/nixos/modules/services/monitoring/librenms.md
> @@ -0,0 +1,84 @@
> [...]
> +```nix
> +networking.firewall.allowedTCPPorts = [
> +  514 # Required for Syslog
> +];
> +networking.firewall.allowedUDPPorts = [
> +  514 # Required for Syslog
> +];
> +services.librenms.ingest-syslog.enable = true;

```suggestion
services.librenms.ingest-syslog = {
  enable = true;
  openFirewall = true;
};
```

In context to my previous comment, I would envision something like this. Thoughts?
