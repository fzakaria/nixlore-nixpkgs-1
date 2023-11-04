From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JACK applications can no longer connect to pipewire with JACK support
Date: Sat, 04 Nov 2023 11:25:21 +0000
Message-ID: <265128.c1793417128@nixpkgs.nixlore.dev>
In-Reply-To: <265128@nixpkgs.nixlore.dev>
References: <265128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265128#issuecomment-1793417128
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this same problem, and I've determined in my case it's sway's security wrapper that unsets it.  If I start sway using /run/current-system/sw/bin/sway, LD_LIBRARY_PATH is set.  If I start sway using /run/wrappers/bin/sway, it is not.

I'm not sure what the right thing to do about this is… Security wrappers have a legitimate reason to unset LD_LIBRARY_PATH…
