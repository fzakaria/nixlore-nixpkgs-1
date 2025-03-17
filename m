From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Git: 2.48.1 -> 2.49.0
Date: Mon, 17 Mar 2025 00:05:11 +0000
Message-ID: <385402.c2727732091@nixpkgs.nixlore.dev>
In-Reply-To: <385402@nixpkgs.nixlore.dev>
References: <385402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385402#issuecomment-2727732091
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We've already broken `leaveDotGit` FOD hashes recently, in #372784. Based both on the discussion there, and the fact that (as best I'm aware) nothing has exploded horrendously in the past month, I'm not worried about this change making anything worse than it already is.

Fair enough! But FWIW, the problem is generally that breaking FOD hashes *doesn’t* blow up: since the cache already has the old version, Hydra never tries to rebuild it, and it’s only years down the line when someone tried to reproduce a build from scratch that it breaks. (But I agree that in this case it seems like it’s probably fine, since `leaveDotGit` is so cursed already.)
