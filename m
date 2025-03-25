From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lact: init module
Date: Tue, 25 Mar 2025 16:43:18 +0000
Message-ID: <338059.c2751888808@nixpkgs.nixlore.dev>
In-Reply-To: <338059@nixpkgs.nixlore.dev>
References: <338059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338059#issuecomment-2751888808
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this worked for me until I tried https://github.com/NixOS/nixpkgs/pull/374771 which triggers failures because of version upgrades.
```
Mar 25 16:28:50 jedha systemd[1]: Started AMDGPU Control Daemon.
Mar 25 16:28:50 jedha lact[769264]: 2025-03-25T15:28:50.461434Z  INFO lact_daemon::config: migrated config version 0 to 1
Mar 25 16:28:50 jedha lact[769264]: 2025-03-25T15:28:50.461443Z  INFO lact_daemon::config: migrated config version 1 to 2
Mar 25 16:28:50 jedha lact[769264]: Error: Could not write config
Mar 25 16:28:50 jedha lact[769264]: Caused by:
Mar 25 16:28:50 jedha lact[769264]:     Read-only file system (os error 30)
```
so something to maybe look out for
