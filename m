From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Sun, 19 Nov 2023 06:53:56 +0000
Message-ID: <265783.rc1398334532@nixpkgs.nixlore.dev>
In-Reply-To: <265783.r1738544963@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev> <265783.r1738544963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1398334532
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden-directory-connector.nix b/nixos/modules/services/security/bitwarden-directory-connector.nix
> @@ -0,0 +1,304 @@
> [...]
> +      homeMode = "711";
> +    };
> +
> +    systemd = {
> +      timers.bitwarden_directory_connector = {
> +        description = "Sync timer for Bitwarden Directory Connector";
> +        wantedBy = ["timers.target"];
> +        partOf = ["bitwarden_directory_connector.service"];

I think I get what you're going for with the dependencies as you set them here, but is this `wantedBy` really necessary? It seems like the `partOf` and the service's own `wantedBy` are sufficient to get it started correctly.
