From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/samba: add system-samba.slice
Date: Wed, 10 Jan 2024 21:04:01 +0000
Message-ID: <279917.c1885729669@nixpkgs.nixlore.dev>
In-Reply-To: <279917@nixpkgs.nixlore.dev>
References: <279917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279917#issuecomment-1885729669
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I see where you're coming from. It would be nice to have this sort of overarching unit that you could start, stop and manage, and it would "contain" all the workers inside.

However, AFAIK slices aren't like that (or at least they're not supposed to be). Starting a slice would only activate the cgroup that are going to contain the services, not the services themselves. Making the slice depend on the dependencies seems to imply that they should be started before the slice, which doesn't make sense. I think that even if we were able to force it to work that way, it might result in some unexpected bugs and weird behavior down the road.
