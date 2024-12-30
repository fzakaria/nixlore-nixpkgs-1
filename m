From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6.qtwebengine: fix build on darwin, disable metal shader compilation
Date: Mon, 30 Dec 2024 17:47:34 +0000
Message-ID: <359755.c2565759930@nixpkgs.nixlore.dev>
In-Reply-To: <359755@nixpkgs.nixlore.dev>
References: <359755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359755#issuecomment-2565759930
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, merge conflicts for one :)

Sorry for forgetting about this.

@azuwis That‘s a known issue; you can look at e.g. `pkgs/development/web/nodejs/v20.nix` for the upstream Zlib patch we‘ve applied to handle it in previous cases. But I suspect Chromium has probably applied it upstream by now and you can get it from there instead to avoid messing with the paths? Patching would be preferable to using the old LLVM in any case.

There‘s also some other LLVM 19‐related V8 backports in there we might need. It’s possible there’s stuff elsewhere in Chromium too but hopefully upstream patches shouldn’t be too hard to find.
