From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `tmp.nix`: mount `/tmp` on a `tmpfs`
Date: Fri, 13 Sep 2024 18:24:40 +0000
Message-ID: <338181.c2349791803@nixpkgs.nixlore.dev>
In-Reply-To: <338181@nixpkgs.nixlore.dev>
References: <338181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338181#issuecomment-2349791803
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Once I've figured how to do a proper release note I'll make a pull request for the `tmpfs` method, and close this one.

@ahydronous The *CONTRIBUTING.md* from the issue template [links to the release note information](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#release-notes), but it's a rather large document that I frequently have to spend minutes to go through myself to make sure I have everything (so don't stress too much about missing that bit in there).
Effectively add a description to the *Backward Incompatibilities* section of [*nixos/doc/manual/release-notes/rl-2411.section.md*](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md), here's a commit that changes a behaviour specifically noting that the *stateVersion* affects the outcome, your release note should look something like that: 0174aa1c564e30eeaab2f0f5e418f060c9009192

This short comment may be useful too:

https://github.com/NixOS/nixpkgs/blob/81f25b10831114a4f3a7c1c1206a678b3f6bc7d4/nixos/doc/manual/release-notes/rl-2411.section.md?plain=1#L3

> I am not convinced this is a good idea. This has the potential to significantly delay boot, as deleting everything in `/tmp` can be a slow process.

As someone who has had issues with customers putting *npm build* output in */tmp* from Jenkins job and having to deal with 3h boot cycles of a machine once (fun times) I can boldly state that this is intended behaviour, well-known behaviour, and data in */tmp* is even **expected** to be *temp*orary by most users, further supported by the existence of [systemd's *PrivateTmp*](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#PrivateTmp=) and friends.
As a sysadmin I am surprised this wasn't the default behaviour in NixOS actually.

> ```nix
> systemd.services.nix-daemon = {
>   environment.TMPDIR = "/var/tmp";
> };
> ```

As an aside, newer Nix versions come with an actual config setting for this, which helps alleviate an issue when running Nix as root, if your nix is new enough you may be able to [use the config option instead of the envvar `TMPDIR`](https://github.com/NixOS/nix/issues/7154#issuecomment-2302075380).
