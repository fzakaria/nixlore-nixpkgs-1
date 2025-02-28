From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Fri, 28 Feb 2025 10:11:55 +0000
Message-ID: <287923.c2690253671@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-2690253671
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the quick check! So if I understand things correctly:
-  `MigrationVersion` keeps track of the configuration file version. 
- If it is not set, or if it's old, qBittorrent will [update](https://github.com/qbittorrent/qBittorrent/blob/6e1b5ec18b31ff38c891f9db44294f555aa4233d/src/app/upgrade.cpp#L483) configuration keys and values where necessary. 
- To avoid this check on startup, `MigrationVerison` should be added to the declarative config.
  - If not, a possibly unnecessary check will be done. This might slow down startup but, as far as I can tell, doesn't have any other large consequences.
