From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add iroh service
Date: Thu, 04 Jul 2024 23:29:45 +0000
Message-ID: <324648.rc1666106592@nixpkgs.nixlore.dev>
In-Reply-To: <324648.patch.bc3957bfd7a4@nixpkgs.nixlore.dev>
References: <324648@nixpkgs.nixlore.dev> <324648.patch.bc3957bfd7a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324648#discussion_r1666106592
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/iroh.nix b/nixos/modules/services/network-filesystems/iroh.nix
> @@ -0,0 +1,275 @@
> [...]
> +      # NB: This is READ ONLY because there's no way to configure the listen port; iroh exposes as
> +      # few configuration knobs as possible. The default port can be read from this read-only
> +      # option, but if a different port is chosen by the service it has to be retrieved another way (?).
> +      listenPort = mkOption {
> +        description = "Address iroh listens on for connections from other nodes. If the port is taken iroh will choose a random port to listen on, so it can't be configured. This port is NOT automatically opened in the firewall.";
> +        type = types.port;
> +        readOnly = true;
> +        default = listenPort;

this value may not be correct so I'm not sure there is much value in having this option
