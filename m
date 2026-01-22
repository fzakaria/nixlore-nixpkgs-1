From: "igor-ramazanov" <igor-ramazanov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/headplane: init module, 0.6.1
Date: Thu, 22 Jan 2026 00:13:47 +0000
Message-ID: <398667.rc2714824920@nixpkgs.nixlore.dev>
In-Reply-To: <398667.rc2714572278@nixpkgs.nixlore.dev>
References: <398667@nixpkgs.nixlore.dev> <398667.rc2714572278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398667#discussion_r2714824920
X-GitHub-Login: igor-ramazanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headplane.nix b/nixos/modules/services/networking/headplane.nix
> @@ -0,0 +1,428 @@
> [...]
> +    systemd.services.headplane = {
> +      description = "Headscale Web UI";
> +
> +      wantedBy = [ "multi-user.target" ];
> +      wants = [ "network-online.target" ];
> +      after = [
> +        "network-online.target"
> +        "headscale.service"

I think this is better indeed, thanks! Done
