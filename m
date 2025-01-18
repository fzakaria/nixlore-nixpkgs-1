From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cursor -> add platforms
Date: Sat, 18 Jan 2025 19:21:43 +0000
Message-ID: <373494.c2599847946@nixpkgs.nixlore.dev>
In-Reply-To: <373494@nixpkgs.nixlore.dev>
References: <373494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373494#issuecomment-2599847946
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh. Looks like we may need to rearrange files a fair bit to make this work. Would you be willing to add me as an editor to your `nixpkgs` fork so I can just drop the changes in?

What needs to change:
1. Update.sh becomes its own file
2. At the end of the `let`, we'll add `if hostPlatform.isLinux then` linux-specific mkDerivation `else` darwin-specific mkDerivation
3. `meta` remains the same.

I wish I had thought of this earlier! A search through nixpkgs shows this is how others do it.
