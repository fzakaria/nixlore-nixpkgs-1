From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/snips-sh: init
Date: Mon, 17 Mar 2025 15:19:20 +0000
Message-ID: <390655.rc1998997405@nixpkgs.nixlore.dev>
In-Reply-To: <390655.patch.3ad01858c5e0@nixpkgs.nixlore.dev>
References: <390655@nixpkgs.nixlore.dev> <390655.patch.3ad01858c5e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390655#discussion_r1998997405
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/snips-sh.nix b/nixos/modules/services/web-apps/snips-sh.nix
> @@ -0,0 +1,156 @@
> [...]
> +          PrivateDevices = "true";
> +          ProtectHome = "true";
> +          ProtectSystem = "strict";
> +          AmbientCapabilities = "CAP_NET_BIND_SERVICE";
> +          WorkingDirectory = cfg.stateDir;
> +          StateDirectory = "snips-sh";
> +          StateDirectoryMode = "0700";
> +          Restart = "always";

Some further hardening may be possible here, similar to the Wakapi module. Can't think of anything rn, but I'm sure snips can run with stricter permissions due to its scope.
