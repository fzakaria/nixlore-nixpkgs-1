From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usrsctp: fix build with clang 15+
Date: Mon, 23 Oct 2023 12:58:18 +0000
Message-ID: <262809.c1775137234@nixpkgs.nixlore.dev>
In-Reply-To: <262809@nixpkgs.nixlore.dev>
References: <262809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262809#issuecomment-1775137234
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think it's a good idea to update this library to some [random commit](https://dont-ship.it/).

Ideally, but that letter assumes projects doing regular releases, which is not the case here. This one doesn’t. It only has three releases, and the last release was very minor (just cleaning up .so versioning). In the [issue][1] requesting what would become the 0.9.4.0 release, it was questioned why people couldn’t just use snapshots instead. The release notes for that version are simply, “Current status as requested in [#561][1].”

> Maybe there's a way to fix this clang16 issue while still using a tagged release. Also this change should go to the staging

Sure, I can write and vendor a patch in nixpkgs. I normally like the to cherry-pick commits from upstream that fix the issue, but those here are mixed in with changes other than just the fixes. I rebased my staging branch last night, so it’s going to be a little while before I have a patch, but I should be able to update this PR by this evening EDT.

[1]: https://github.com/sctplab/usrsctp/issues/561
