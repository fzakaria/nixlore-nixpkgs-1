From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-update: Mistakenly alters `tag` when called via bulk update script
Date: Sat, 08 Feb 2025 01:24:35 +0000
Message-ID: <379898.c2644407778@nixpkgs.nixlore.dev>
In-Reply-To: <379898@nixpkgs.nixlore.dev>
References: <379898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379898#issuecomment-2644407778
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am aware of the shortcomings of the update script. I can only improve it gradually, I'm mostly doing python maintenance alone.

I'm curious how this regression developed. The script was working up until a week or so ago.

It may be an artifact of the messy way langchain-ai publishes updates (extremely frequently so you have to go a ways back in the release list to find everything) plus all in a monorepo. I could write some python code to manage calling `update-script` which should (hopefully) fix it for these monorepos.

Do we have any idea how many packages have been hit by this issue? If it's just mine, I'll build the workaround.

> We could skip packages with bespoke update scripts, I guess.

I initially thought this was only happening with bulk updates via. r-ryantm, but it also happens when using the maintainers update script from the command line. But yes, excluding these from automatic updates would limit the risk while looking for a longer-term fix.
