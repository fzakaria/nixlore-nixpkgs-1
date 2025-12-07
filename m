From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] udp-over-tcp: init at 0.4.0 (+ nixos/udp-over-tcp)
Date: Sun, 07 Dec 2025 11:28:27 +0000
Message-ID: <418826.rc2596246008@nixpkgs.nixlore.dev>
In-Reply-To: <418826.patch.b5fff63550c8@nixpkgs.nixlore.dev>
References: <418826@nixpkgs.nixlore.dev> <418826.patch.b5fff63550c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418826#discussion_r2596246008
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/udp-over-tcp.nix b/nixos/modules/services/networking/udp-over-tcp.nix
> @@ -0,0 +1,199 @@
> [...]
> +  configToService = type: buildCmdline: listen: conf: {
> +    name = "${type}-${listen}";
> +    value = {
> +      description = "${type} tunnel from ${listen} to ${conf.forward}";
> +      after = [ "network-online.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      reloadIfChanged = true;
> +      serviceConfig = {

Does this need to run as root? I'd be happy if we could add some hardening options to these services and just add CAP_NET_ADMIN if that is required. You can probably just test it with [this set of options](https://github.com/oddlama/nixpkgs/blob/2b78ecc45e163d655c08c9a4cffb4a91c66d0493/nixos/modules/services/networking/firezone/gateway.nix#L108-L151) and see if it works.
