From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amule: fix and improve
Date: Wed, 10 Dec 2025 16:08:55 +0000
Message-ID: <403310.rc2607289415@nixpkgs.nixlore.dev>
In-Reply-To: <403310.rc2274908286@nixpkgs.nixlore.dev>
References: <403310@nixpkgs.nixlore.dev> <403310.rc2274908286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403310#discussion_r2607289415
X-GitHub-Login: aciceri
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

Not sure about this, for instance in my scenario I've set only `openPeerPorts` to `true` but I've the amule web server enabled (I'm exposing it through nginx).
