From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dvdauthor
Date: Fri, 20 Jun 2025 21:40:37 +0000
Message-ID: <418548.c2992994152@nixpkgs.nixlore.dev>
In-Reply-To: <418548@nixpkgs.nixlore.dev>
References: <418548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418548#issuecomment-2992994152
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

reverting the following updates to libxml2 fixes the dvdauthor build:
- `git revert 2c5c02846e7591d1ceae61e4019237a919b1fca0` (2c5c02846e7591d1ceae61e4019237a919b1fca0)
- `git revert e258dc4b328fae867ff6db8876c31b5dc707ac79` (e258dc4b328fae867ff6db8876c31b5dc707ac79)

i.e. downgrading libxml2 2.14.3 -> 2.13.8. there's a [reference to an ABI change](https://github.com/NixOS/nixpkgs/pull/396195#issuecomment-2881757108) as part of this update (including a plausible, but untested fix), which is likely why dvdauthor claims to not find libxml2.
