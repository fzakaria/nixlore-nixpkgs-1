From: "ZeroEcks" <ZeroEcks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omada-software-controller: init at 6.3.0.45
Date: Wed, 26 Aug 2026 06:12:18 +0000
Message-ID: <345652.c5421348041@nixpkgs.nixlore.dev>
In-Reply-To: <345652@nixpkgs.nixlore.dev>
References: <345652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345652#issuecomment-5421348041
X-GitHub-Login: ZeroEcks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great to see this has some activity. I vendored this into my configuration ages ago, mostly to save evaluation time.

Some notes from me, that are all minor;

- It seems TP-Link is halfheartedly renaming this to "Omada Network Application". Now it's half changed everywhere and none of the places packages really care about... but just a heads up. It's very halfhearted, I honestly have no idea if this should be renamed or not based on that.
- I use `jdk` (currently v21) instead of `openjdk17`, I would stick with openjdk17, but it seems it's not too sensitive to jdk versions.
- I also have references to `openjdk17_headless` and it seems that `install.sh` in upstream references it. I think simply swapping from `openjdk17` to `_headless` might be worth a shot if you have not tried it.

And finally... I see the package.nix takes itself as an input? I don't quite get what that does (or honestly how it works)?

Otherwise LGTM :)
