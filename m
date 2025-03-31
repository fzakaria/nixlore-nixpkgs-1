From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_25.05_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Mon, 31 Mar 2025 19:17:45 +0000
Message-ID: <393359.c2767173050@nixpkgs.nixlore.dev>
In-Reply-To: <393359@nixpkgs.nixlore.dev>
References: <393359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393359#issuecomment-2767173050
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait, the plan is to bump the default Nix during the freeze month? I don’t think that’s a good idea.

As I understand it, the 2.26+ packaging still has breaking interface changes; I was worried about even shipping `nixVersions.latest` like that, but I definitely don’t think they are acceptable for us to ship as `nix` without a proper deprecation cycle. I think we should certainly ship 25.05 with the current 2.24 default that has proven stable enough, and think about getting the packaging for the latest versions in shape to ship as the default early in the 25.11 cycle.

Maybe if https://github.com/NixOS/nixpkgs/pull/393509 lands that would derisk an update to the latest version? But we try to time major bumps like this early in the release cycle rather than late for a reason.
