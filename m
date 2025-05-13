From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: Clarify commit separation convention
Date: Tue, 13 May 2025 02:48:47 +0000
Message-ID: <400934.c2874909597@nixpkgs.nixlore.dev>
In-Reply-To: <400934@nixpkgs.nixlore.dev>
References: <400934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400934#issuecomment-2874909597
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another reason to split commits: if a file is renamed and changes are made, sometimes it no longer gets considered a rename. So typically, if I'm refactoring a package and moving it to by-name, I have one commit that moves the package to by-name and only minor supporting changes _if needed_, and then the rest of the refactor in separate commits.

Small commits also help in the case that you make a minor change (like enabling an option) that turns out to have been disabled for a good reason. Then, you can just `git rebase -i` away the commit and it's like it never existed. Sure, you _could_ amend the commit, but that's more work IMO. Merging commits really should be reserved for when both depend on each other (e.g. adding a package and fixing its build).

For an example of small commits coming in handy due to both cases, see https://github.com/NixOS/nixpkgs/pull/406106
