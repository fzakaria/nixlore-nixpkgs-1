From: "spacedome" <spacedome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update Request: mullvad-vpn: sync daemon and GUI
Date: Mon, 29 Dec 2025 00:07:24 +0000
Message-ID: <424929.c3695159452@nixpkgs.nixlore.dev>
In-Reply-To: <424929@nixpkgs.nixlore.dev>
References: <424929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424929#issuecomment-3695159452
X-GitHub-Login: spacedome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this issue with both the cli and the gui. Checked versions and saw the following:
- CLI version: 2025.13 
- Daemon version: 2025.14

It seemed to be caused by accidentally having both `services.mullvad-vpn.enable = true;` and having `mullvad-vpn` in `environment.systemPackages` at the same time. Removing one fixed the issue for me.
