From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Team request - NixOS/browser-maintainers
Date: Wed, 11 Jun 2025 19:13:42 +0000
Message-ID: <415695.c2963893346@nixpkgs.nixlore.dev>
In-Reply-To: <415695@nixpkgs.nixlore.dev>
References: <415695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415695#issuecomment-2963893346
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe @r-ryantm looks at GitHub as well as Repology, but Repology is fundamentally reactive: it only updates when another distro packages the update. So it's never a suitable source when we need to update proactively, as it relies on piggy-backing on the state of maintenance in other repositories 

I am just not convinced the problem looks like "we have lots of browsers with highly dedicated non-committer maintainers and the bottleneck is them not being able to find committers to work with for merges". Usually the problematic security-sensitive packages aren't getting update PRs at all, or have upstreams that don't backport fixes quickly to begin with. We have a security triage room on Matrix to get quick review and merge of security-critical PRs. If the bottleneck was placed in such a way as for this team to be able to resolve it then I'd expect to see browser PRs posted there or problem packages regularly having a history of quick security fix PRs that aren't getting merged fast enough. Usually it's that the PRs aren't happening proactively at all.

So I am concerned this attempts to fix a symptom (no committers vouching for the maintenance of some neglected browser packages) without addressing the cause (nobody has the free time, interest, and package-specific expertise to be actively enough engaged in maintaining those packages and monitoring that fixes from upstream browsers are making their way into a fork).

I don't think it's unrealistic to expect someone to subscribe to release notifications for a browser they maintain and do some due diligence on security advisories of its upstreams. It takes time, for sure, but we have a responsibility to users and if nobody is willing or able to put that time into simple version bumps then I don't see how we could expect anybody to monitor update automation for them. I support automating work in Nixpkgs, but it feels like you're proposing to use it as a replacement for having people take responsibility for security-critical packages. That's not going to work.
