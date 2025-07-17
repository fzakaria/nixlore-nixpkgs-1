From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should options mentioned in old release notes have to be up to date?
Date: Thu, 17 Jul 2025 21:10:01 +0000
Message-ID: <385073.c3085480464@nixpkgs.nixlore.dev>
In-Reply-To: <385073@nixpkgs.nixlore.dev>
References: <385073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385073#issuecomment-3085480464
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > They should contain release notes from all versions; effectively a changelog.
> 
> I think we should at least consider re-thinking this. Do we *really* need it?
> 
> One alternative could be to:
> - Keep the manual for older versions up.
> - Automatically link to the release notes section of the older manual.
> 
> This way, we'd only need a list of the links / versions, but not a full integration of the old release notes into the current docs *build*.

I'm fine with this, if we are willing to host the manual from older versions indefinitely.

Idk what the storage/usage/etc implications of this would be.

We'd also have to retrospectively implement this for all versions that currently have release notes.

A similar alternative would be to have a release notes archive branch/repo/etc, that contains release notes for old unmaintained versions.

That way we wouldn't have to go back and retrospectively build the manual for every old version; whenever we mark a version as unmaintained we also add its release notes to the archive.


> We can also have a system that allows backporting release note changes without manual adjustments - and still putting them into the respective release notes for the current branch. One scheme would be to put every entry for release notes in a separate file with unique name. When backporting, the same file in the same folder will be created. The docs build will then assemble all those files into the actual release notes. Also avoids all the annoying merge conflicts.

Having loose files for each rl-entry has been proposed previously, and I believe it is still planned. This would definitely remove merge conflicts, so is worth doing.

I'm not sure how it solves the issue of "we shouldn't add/change released release notes on master" though.

I assume adding a file would count as adding an entry to the unstable release notes, which is not correct if the change will be backported.

Additionally, it would be impossible to use this system to modify existing entries, since we're proposing those files get deleted on release.

We would still need to postpone writing/editing release notes for a backported change until the actual backport PR.

I'm not saying this workflow is wrong, but it is certainly a different workflow that authors/maintainers/committers would need to be aware of.
