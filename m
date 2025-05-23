From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-24.11] mattermost: 9.11.13 -> 9.11.16; mattermostLatest: 10.7.1 -> 10.8.1
Date: Fri, 23 May 2025 07:08:46 +0000
Message-ID: <410047.c2903485295@nixpkgs.nixlore.dev>
In-Reply-To: <410047@nixpkgs.nixlore.dev>
References: <410047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410047#issuecomment-2903485295
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have mostly confirmed this issue as an authenticated RCE by a low privileged user. The systemd unit hardening we did for 25.05 will likely improve things, but there is likely still room to improve the hardening of the plugins directory, which may contain executable code, by somehow prepopulating it into the Nix store.

All 24.11 and 25.05 running Mattermost 9.11+ in a default configuration are vulnerable.

https://mattermost.com/security-updates/

Since any 9.11 is affected which means all of 24.11, I am self merging this pending approval.
