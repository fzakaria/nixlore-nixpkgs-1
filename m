From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-meta: init at 0.2.0
Date: Mon, 01 Apr 2024 15:51:26 +0000
Message-ID: <296718.rc1546481983@nixpkgs.nixlore.dev>
In-Reply-To: <296718.patch.5effc7956aca@nixpkgs.nixlore.dev>
References: <296718@nixpkgs.nixlore.dev> <296718.patch.5effc7956aca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296718#discussion_r1546481983
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-meta.nix b/nixos/modules/services/matrix/mautrix-meta.nix

Just for reference here is my config (slightly redacted):

```nix
{ config, pkgs, lib, ... }: {
	imports = [
		./kevincox-backup.nix
		./synapse.nix
		./tor.nix
	];

	services.mautrix-meta.instances.facebook = {
		enable = true;
		settings = {
			homeserver.domain = "bridges.example";
			homeserver.address = "http://[::1]:8008";

			bridge = {
				delivery_receipts = true;
				backfill = {
						history_fetch_pages = -1;
						catchup_fetch_pages = -1;
				};

				permissions = {
					"@me:users.example" = "admin";
				};

				provisioning.shared_secret = "disable";
			};

			logging = {
				min_level = "info";
				writers = [{
					type = "stdout";
					format = "json";
				}];
			};

			meta = {
				mode = "facebook-tor";
				proxy = "socks5://localhost:${toString config.services.tor.client.socksListenAddress.port}";
			};
		};
	};

	kevincox.backup.paths = [ config.services.mautrix-meta.instances.facebook.dataDir ];
}
```
