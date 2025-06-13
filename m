From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sharkey: init at 2025.4.3
Date: Fri, 13 Jun 2025 13:53:35 +0000
Message-ID: <411635.rc2145155294@nixpkgs.nixlore.dev>
In-Reply-To: <411635.patch.01971a632323@nixpkgs.nixlore.dev>
References: <411635@nixpkgs.nixlore.dev> <411635.patch.01971a632323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411635#discussion_r2145155294
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/sharkey.nix b/nixos/tests/web-apps/sharkey.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  nodes.machine =
> +    { pkgs, ... }:
> +    {
> +      services.sharkey = {
> +        enable = true;
> +        setupMeilisearch = true;
> +        environmentFiles = [ "/run/sharkey/environment" ];

Minor note, since people might theoretically look at the NixOS test as an example configuration: systemd will automatically clean the created runtime directory, i.e. `/run/sharkey`, after the service is shut down. So in the NixOS test, it appears to work fine since it first manually creates the runtime directory, sets up the environment file and then immediately starts the service. Starting Sharkey a second time doesn't work though.
The config example above instead uses `/run/secrets` which is fine. (I stumbled upon this during reviewing and first misread /run/secrets` as `/run/sharkey` in the config example, which wouldn't have been ideal as a config example)
