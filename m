From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-render-docs: init redirects system
Date: Tue, 12 Nov 2024 12:00:45 +0000
Message-ID: <353513.c2470347844@nixpkgs.nixlore.dev>
In-Reply-To: <353513@nixpkgs.nixlore.dev>
References: <353513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353513#issuecomment-2470347844
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hsjobeki do you think we should also block merging on the tools to fix the issues automatically? Given we reduce the scope of the checks to the hand-written identifiers, not that many people should be affected by the new constraints. Which is why I would suggest not blocking on the helpers, but only on filtering out the automatic identifiers from the static mapping.

Also, @hsjobeki how does noogle.dev detect aliases? As opposed to NixOS options, the library doesn't seem to have an "authoritative" instance of a function, which means we wouldn't be able to actually build redirects from aliases. Could mean we need extra infrastructure that works like option aliasing, and can be somehow hooked into from docs rendering.

If this gets too involved, the very least we could do is filtering out the library identifiers entirely and just not making any new guarantees for now. Actually, we could unblock this PR by merely filtering out all auto-identifiers and then adding redirect construction for them later.
