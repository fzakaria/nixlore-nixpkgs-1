From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_14: fix build
Date: Thu, 02 Jan 2025 09:08:12 +0000
Message-ID: <368091.c2567461527@nixpkgs.nixlore.dev>
In-Reply-To: <368091@nixpkgs.nixlore.dev>
References: <368091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368091#issuecomment-2567461527
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think I found the issue: if an output is already registered (man output here, not entirely sure why yet), Nix removes the otuput from the list of outputs that need reference checks. That's reasonable, but this exact list is also used to check if an output has references to another output (lib -> man).
>
> [...]
> 
> If my theory is correct, this patch is also not helping: it simply works now because `man` with this patch isn't registered. 

In that case, a proper fix for now would be to add outputChecks for the other outputs, including man, too, right?

> But I'll try to verify this. I'm not sure how to move forward though. Best idea I have is backport aggressively and drop support for broken Nix versions. Somehow our recent interactions always converge to increasing nixpkgs' minver ;-)

Yeah... I guess that's the only way to do it. I assume this bug hasn't been noticed so far, because postgresql is literally the first derivation in nixpkgs to use outputChecks. If we want to go forward with structuredAttrs, we'd need to make sure that all supported nix versions do work properly with outputChecks.
