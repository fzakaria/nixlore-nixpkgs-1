From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Release notes generator
Date: Sun, 22 Oct 2023 15:49:07 +0000
Message-ID: <262296.c1774128335@nixpkgs.nixlore.dev>
In-Reply-To: <262296@nixpkgs.nixlore.dev>
References: <262296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262296#issuecomment-1774128335
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@h7x4

> Just for clarity's sake, which group are you referring to here? The NixOS documentation team?

@pennae (who is currently not acting on behalf of the docs team and just giving personal opinions)

@alejandrosame

> Why is the concatenation haphazardous? I don't follow here. The current state of release notes is a collection of list entries, which can be enforced as a format need be.

because it's making a number of assumptions about the fragments it's concatenating to make this concatenation in any way legal. imagine a fragment that opens a code block but forgets to close it, the version of the PR we looked at would've produced a completely messed up result—which is not dangerous (we do have the release editor!), but it can be avoided.

> I don't understand what you mean here.

the directory structure seems to be `<type of item>/<thing that changed>`, which seems a bit backwards. if we want to organize things to make notes easier to write we should probably invert that to `<thing that changed>/<type of change>`. and at that point we're not very far from attaching the entries not as markdown fragments but as something richer to the changed modules themselves (eg as meta items).

just to be clear: we absolutely agree that the release notes process can be improved greatly. your proposal is a good start into an investigation, but as it stands it makes writing release notes *harder*, not easier (and doesn't solve the problem of merge conflicts, they're just in different files now). splitting the one large file into individual changes that are somehow reassembled *is* good, but in doing that we shouldn't lose sight of the people writing those entries. (and while we're there it would also be excellent to be able to export a changelog for single modules, for just nixpkgs, etc. that would make an excellent feature for the manual: "i use modules X, Y and Z, what do need to be aware of during the update?")
