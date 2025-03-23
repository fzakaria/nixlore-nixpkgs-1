From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdk: replace jdk23 with jdk24
Date: Sun, 23 Mar 2025 02:27:29 +0000
Message-ID: <391811.c2745976011@nixpkgs.nixlore.dev>
In-Reply-To: <391811@nixpkgs.nixlore.dev>
References: <391811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391811#issuecomment-2745976011
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I've said elsewhere, I don't think non-LTS JDKs should be removed in the exact same commit in which the new ones are added. There should at least be a brief period where they both are available. This would allow dependent packages some time to update to the new JDK and would remove the requirement of updating all dependencies before the new JDK is merged.

For example, The update from 22 to 23 broke `jextract`. I have WIP PR #384028 to fix it. I'm not sure if this PR will break it again.
