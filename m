From: "leroycep" <leroycep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stop setting $PAGER by default
Date: Fri, 06 Dec 2024 05:46:34 +0000
Message-ID: <361613.c2522191040@nixpkgs.nixlore.dev>
In-Reply-To: <361613@nixpkgs.nixlore.dev>
References: <361613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361613#issuecomment-2522191040
X-GitHub-Login: leroycep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My 2¢ would be that PAGER is akin to EDITOR: it is an agreed-upon (not necessarily standardized or codified) environment variable that users may set to indicate what pager they'd like to use, but it should default to something — there might be software that fail less-than-gracefully without a pager, 

It would be nice to get some concrete examples of software that fails less-than-gracefully without `$PAGER` being set. That's partially why I opened this issue instead of a pull request.

On the other hand, `jujutsu` provides a clear case of the opposite; software that fails _because_ `$PAGER` was _unintentionally_ set.

> and I can't name a single example aside from Jujutsu that has its own builtin pager.

For what it's worth, the improvement I saw wasn't from using jujutsu's builtin pager, it was from jujutsu using `less -FRX` instead of just `less`.

> Although, unlike EDITOR, there's no module options AFAICT that overrides the default PAGER setting, which IMO is surprising behavior (and our usage of less is not without bugs at times (see https://github.com/NixOS/nixpkgs/issues/354377), so I think that could be one area of improvement

Maybe something like `disable-default-pager-environment-variable`? Though setting and unsetting environment variables isn't particularly difficult usually, and my contention here is more about the unexpected default that led to a degraded user experience.

> It doesn't need to be set but it is helpful when the output is longer than the height of console.

Yes, that's why terminal pagers exist. I don't doubt that.

> As for why it doesn't need to be set and is still set regardless is because that's the standard practice, even on Arch (last I used it).

`$PAGER` isn't set for me on my Arch install, but I'll admit that my Arch install may atypical, and I have no idea what is standard. I wonder if a change was made? Perhaps there is some discussion.

> You can learn about how jujutsu interprets it here: https://martinvonz.github.io/jj/latest/config/#pager

I link that in my very first post, and that brings me back to my point: Jujutsu and NixOS are using the $PAGER environment in two different ways that are incompatible with each other. Either:

1. `jujutsu`'s interpretation that `$PAGER` is a user configuration variable is wrong, and it should stop relying on `$PAGER` to implement things like `--quit-if-one-screen`, or
2. NixOS's interpretation of `$PAGER` as some kind of fallback is wrong, and it should stop setting `$PAGER` by default.

>> Is there a way to unset the `$PAGER` from the NixOS configuration?
>
> `export PAGER=` (yes, nothing on the right hand side)

That isn't unsetting it from the NixOS configuration. For comparison, setting it via `export PAGER=`:

```console
[geemili@aitxero seizer]$ export PAGER=
[geemili@aitxero seizer]$ jj
Warning: Failed to spawn pager '': No such file or directory (os error 2)
Hint: Consider using the `:builtin` pager.
@  yszvwyrk opensource@geemili.xyz 2024-11-29 14:47:03 69afd953
│  (empty) (no description set)
◆  vyykmmnn opensource@geemili.xyz 2024-11-29 14:46:31 dev git_head() 1bdaaed6
│  feat(seizer.Image): add function that detects image format at comptime
~
```

Using `unset PAGER` (equivalent to not setting it in the first place):

```console
[geemili@aitxero seizer]$ unset PAGER
[geemili@aitxero seizer]$ jj
@  yszvwyrk opensource@geemili.xyz 2024-11-29 14:47:03 69afd953
│  (empty) (no description set)
◆  vyykmmnn opensource@geemili.xyz 2024-11-29 14:46:31 dev git_head() 1bdaaed6
│  feat(seizer.Image): add function that detects image format at comptime
~
```

`man` will also fail if `$PAGER` is set to an empty string instead of being unset. It will simply dump the entirety of the man page to the terminal instead of defaulting to `less`.
