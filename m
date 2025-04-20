From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-slack: 0.2.0 -> 0.2.1
Date: Sun, 20 Apr 2025 17:55:54 +0000
Message-ID: <400089.c2817274440@nixpkgs.nixlore.dev>
In-Reply-To: <400089@nixpkgs.nixlore.dev>
References: <400089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400089#issuecomment-2817274440
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Change looks ok, but for some reason `nixpkgs-review` doesn't build the package for me.

Hmm, I was able to build it manually on both x86_64 and aarch64.

Maybe it failed because it depends on an insecure package `olm`?
This could be cirmcumvented with: ```(pkgs.mautrix-slack.override { withGoolm = true; });``` or ```NIXPKGS_ALLOW_INSECURE=1```
