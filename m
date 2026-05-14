From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/lasuite-drive: init
Date: Thu, 14 May 2026 18:04:44 +0000
Message-ID: <409878.rc3243317256@nixpkgs.nixlore.dev>
In-Reply-To: <409878.rc3237411252@nixpkgs.nixlore.dev>
References: <409878@nixpkgs.nixlore.dev> <409878.rc3237411252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409878#discussion_r3243317256
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lasuite-drive.nix b/nixos/modules/services/web-apps/lasuite-drive.nix
> @@ -0,0 +1,523 @@
> [...]
> +
> +    environment.systemPackages = [ manage ];
> +
> +    systemd.services.lasuite-drive = {
> +      description = "Drive from SuiteNumérique";
> +      after = [
> +        "network.target"
> +      ]

If you bind to a wildcard network.target is fine, if you bind to a specific IP address you'd want network-online.target
