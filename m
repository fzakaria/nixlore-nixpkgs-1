From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zen-browser: init at 1.23.4b
Date: Sat, 28 Dec 2024 03:42:21 +0000
Message-ID: <363992.c2564158533@nixpkgs.nixlore.dev>
In-Reply-To: <363992@nixpkgs.nixlore.dev>
References: <363992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363992#issuecomment-2564158533
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * This is substantially based on the work in [zen-browser: init at 1.0.1-a.22 #347222](https://github.com/NixOS/nixpkgs/pull/347222), but the commit metadata contains no credit to @matthewpi. Either the Git commit author should be restored or a `Co-authored-by:` trailer should be added to give appropriate credit and avoid a licence violation.

@matthewpi is now credited .

> * This duplicates code from `buildMozillaMach`, some of it incorrect as a result (e.g. the LTO stuff looks wrong). It would be best for us to apply their patchset on top of the pristine Firefox source ourselves and then use the standard `buildMozillaMach` rather than relying on their own build tool.

I mean that could work but the problem I run into is using an update script to update the browser in less than 72hrs.
But also another problem is fetching where the patches are could get complex and if paths change then yeah it could break.

> * The LLVM closure stuff should of course be addressed.

I haven't found the root cause because I am working on getting darwin builds working.

> However, I want to be clear that I think the upstream security posture is the overriding concern here and that solving these secondary issues alone would not be sufficient to merge this PR.

Just to note I am note I am keeping this draft until stable or they improve their security but most likely stable would be better as hopefully security improves I have let @mr-cheff know in discord about this and to reflect on this.
