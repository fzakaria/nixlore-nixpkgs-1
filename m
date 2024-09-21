From: "MatrixManAtYrService" <MatrixManAtYrService@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pre-commit: fix import bug for built-in hooks
Date: Sat, 21 Sep 2024 22:15:06 +0000
Message-ID: <342436.c2365338292@nixpkgs.nixlore.dev>
In-Reply-To: <342436@nixpkgs.nixlore.dev>
References: <342436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342436#issuecomment-2365338292
X-GitHub-Login: MatrixManAtYrService
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that at a casual glance, most would classify pre-commit as an application and not a library.  I did, which is why in https://github.com/NixOS/nixpkgs/pull/235123 I prevented it from propagating its build inputs since I had no reason to import them and they were interfering with other python libraries in the same environment.

@phaer I believe the PRs you linked are trying to do for python applications *in general* what that PR does specifically for pre-commit.

But pre-commit is a bit strange because there are a few cases where it tries to import parts of itself in a subprocess.  These cases are listed as [meta hooks](https://github.com/pre-commit/pre-commit/tree/main/pre_commit/meta_hooks), but they're configured to run via the `system` language.   https://github.com/NixOS/nixpkgs/pull/235123 cleaned up the environment known to `system` such that pre-commit could not find itself, which broke the meta hooks (shame on me for not noticing, I wasn't using them).

Here I am indeed
> patching an extra feature in upstream software to work around long-standing quirks of nixpkgs python handling

and I agree that it's regrettable that it has to exist at all.  But I think the change that it makes is sensible.  It adds a `meta` language which corresponds with the meta hooks so that they can be run with a non-cleaned-up PYTHONPATH. Meanwhile, the system hooks continue to be run in an environment without pre-commit's build dependencies.

I think it's fairly robust because any new meta hooks that are later added to pre-commit are likely show up [here](https://github.com/pre-commit/pre-commit/blob/de8590064e181c0ad45d318a0c80db605bf62a60/pre_commit/clientlib.py#L239) which means that they'll get the patched language type automatically.

As for system hooks... they end up with `PATH` and `PYTHONPATH` as they're collected via the `pre-commit` wrapper script.  I think that's pretty authentic to the meaning of `system`.  It's everything that was lying around when the command was invoked. I don't think this is likely to break them.  It would've broken them if they were relying on pre-commit's python dependencies, but https://github.com/NixOS/nixpkgs/pull/235123 already removed those (oops).

I'm happy to add a document or a warning somewhere if we think it's warranted, but I would need a bit of guidance about where to put it.
