From: "ipetkov" <ipetkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ups: fix shutting down the UPS from primary monitors
Date: Tue, 12 Dec 2023 23:44:22 +0000
Message-ID: <273397.rc1424688991@nixpkgs.nixlore.dev>
In-Reply-To: <273397.rc1423239103@nixpkgs.nixlore.dev>
References: <273397@nixpkgs.nixlore.dev> <273397.rc1423239103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273397#discussion_r1424688991
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/ups.nix b/nixos/modules/services/monitoring/ups.nix

Ideally the `systemd` integration would specify it's `NUT_CONFPATH`/`NUT_STATEPATH` because this is the module which implements placing the files in `/etc/nut/` and we keep the actual package build as close to upstream as possible. Especially with the prospect of reverting some of the patching changes below, I'd be inclined to keep these as is for now

(I don't know much about `NUT_STATEPATH` or any assumptions there so I have no plans on changing it atm!)
