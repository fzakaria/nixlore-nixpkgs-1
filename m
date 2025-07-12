From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PR-based workflow for periodic merges
Date: Sat, 12 Jul 2025 10:08:53 +0000
Message-ID: <424345.c3065025160@nixpkgs.nixlore.dev>
In-Reply-To: <424345@nixpkgs.nixlore.dev>
References: <424345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424345#issuecomment-3065025160
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would there be any value to run `treefmt` after the merge? Aka does it happen that a merge is clean, but formatting needs to be fixed afterwards?

Oh yeah, forgot to reply to this: I worry that this is possible but haven't come up with a concrete example. It's easy to come up with one for the keep-sorted thing. I think if it's possible it's rare and we can certainly punt this problem to merge queues which will solve it for good.

> Yeah I mostly said that because I _assumed_ a proposal would not be taken well, because it could induce more work.

Yeah to be clear I'm only speaking for myself, and personally I already do PRs for trivial fixups that others would push directly. But I think that it would actually make the merge flow easier to have it gate on eval, and hopefully force-pushing to the merge PR and hitting the button can be convenient enough that it's worth the auditability and cleaner flow. There are fundamental constraints that mean the workflow for these branches will always be different from the standard one as long as they exist, but the more normal we can make it the more accessible it'll be to participate, too.

BTW another thing that's quite horrible is when a change on `-next` makes a package a mass rebuild and then it gets changed on `master`. So also preventing the automatic merge and flagging it up for manual review when the rebuild count is huge would be great.

> One open question for me: _How_ is the PR actually merged?
> 
> We most likely can't do a fast-forward merge there, because staging-next or staging might have been merged into in the meantime. We can either do a rebase merge in this case or do another merge commit. Would be we OK with the latter? This basically means two merge commits per level, not one.

Does GitHub let you hang fast-forwards off the merge button? (For only some branches/PRs?)

If the fallback workflow is force-pushing to the PR and hitting the button, then if we're limited to merge commits there it seems best to just be consistent. But I don't know how much more tangled it would make the graph view.

The branches are sufficiently low-traffic that I don't think fast-forwards would be a problem; the bot can just rebase the merge (even if someone else force-pushed to it) if the target moved since. (I think you can convince Git to rebase merge commits sensibly if you ask really nicely. *Jujutsu fixes this!*)

> Crazy idea, way in the future, **iff** we can make both the diff-printing and the showing the conflicts work nicely: We could try to use [mergigraf](https://codeberg.org/mergiraf/mergiraf) as a merge driver to resolve some conflicts automatically - of course only with manually double checking the result. It could potentially save manually pushing to branches when the merge conflict was only about a change of formatting.

Now that nixfmt adjusted its formatting to reformat whole blocks of concatenations less this should hopefully be less common. But yeah it's an interesting idea. It does expand our "TCB", but I guess we are a long way off from worrying about a supply chain attack through a merge tool.
