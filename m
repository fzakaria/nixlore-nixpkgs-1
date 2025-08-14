From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amule: fix and improve
Date: Thu, 14 Aug 2025 00:11:15 +0000
Message-ID: <403310.rc2274908286@nixpkgs.nixlore.dev>
In-Reply-To: <403310.patch.c156fc5dbe81@nixpkgs.nixlore.dev>
References: <403310@nixpkgs.nixlore.dev> <403310.patch.c156fc5dbe81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403310#discussion_r2274908286
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/amuled.nix b/nixos/modules/services/networking/amuled.nix
> @@ -1,89 +1,506 @@
> [...]
> +      description = "Group under which amule runs";
> +    };
> +
> +    openPeerPorts = mkEnableOption "open the peer port(s) in the firewall";
> +
> +    openExternalConnectPort = mkEnableOption "open the external connect port";
> +
> +    openWebServerPort = mkEnableOption "open the web server port";

```suggestion
    openFirewall = mkEnableOption "opening the aMule ports in the firewall";
```
Any reason why this can't be combined into one `openFirewall` setting? Enabling it will open the aMule ports, and if the webserver is also enabled, then it'll open the webserver port as well.
