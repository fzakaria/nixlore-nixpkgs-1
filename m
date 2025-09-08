From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] udp-over-tcp: init at 0.4.0 (+ nixos/udp-over-tcp)
Date: Mon, 08 Sep 2025 20:34:02 +0000
Message-ID: <418826.rc2331316039@nixpkgs.nixlore.dev>
In-Reply-To: <418826.rc2330347710@nixpkgs.nixlore.dev>
References: <418826@nixpkgs.nixlore.dev> <418826.rc2330347710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418826#discussion_r2331316039
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/udp-over-tcp.nix b/nixos/modules/services/networking/udp-over-tcp.nix
> @@ -0,0 +1,204 @@
> [...]
> +    options = commonOptions;
> +  };
> +
> +  configToService = type: buildCmdline: listen: conf: {
> +    name = "${type}-${listen}";
> +    value = {
> +      description = "${type} tunnel from ${listen} to ${conf.forward}";
> +      after = [ "network.target" ];

Indeed, we might want to listen on something that requires an IP.
