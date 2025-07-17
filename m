From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should options mentioned in old release notes have to be up to date?
Date: Thu, 17 Jul 2025 19:34:41 +0000
Message-ID: <385073.c3085247218@nixpkgs.nixlore.dev>
In-Reply-To: <385073@nixpkgs.nixlore.dev>
References: <385073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385073#issuecomment-3085247218
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> They should contain release notes from all versions; effectively a changelog.

I think we should at least consider re-thinking this. Do we *really* need it?

One alternative could be to:
- Keep the manual for older versions up.
- Automatically link to the release notes section of the older manual.

This way, we'd only need a list of the links / versions, but not a full integration of the old release notes into the current docs *build*.

---

> This would change the workflow for backporting changes that require updating the stable release notes. Previously, it was possible to make changes to the previous release notes on master, and then do a "clean" backport to stable. If we don't have those release notes on master, then the backport PR would additionally need to be the place where release notes are written.

I consider the current situation not a "feature", but a bug! It's not reasonable, imho, having to write the release notes for the backport while creating the PR to master. "PR to master" and "backport" should be entirely decoupled, imho.

We can also have a system that allows backporting release note changes without manual adjustments - and still putting them into the respective release notes for the current branch. One scheme would be to put every entry for release notes in a separate file with unique name. When backporting, the same file in the same folder will be created. The docs build will then assemble all those files into the actual release notes. Also avoids all the annoying merge conflicts.

What about:
- One file per change, assemble release notes on stable + unstable.
- When a release is branched off, all files in the release notes folder are deleted.
- We keep the docs build for all older versions up and link to those from a central place.

This would prevent all kinds of merge conflicts, would make backporting a breeze (always do the right automatically) and solve this issue (old release notes won't need to be updated).
