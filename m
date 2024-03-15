From: "allgreed" <allgreed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why do I get GRUB 452 Pointer out of range when upgrading to 23.11?
Date: Fri, 15 Mar 2024 02:45:41 +0000
Message-ID: <293038.c1998844381@nixpkgs.nixlore.dev>
In-Reply-To: <293038@nixpkgs.nixlore.dev>
References: <293038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293038#issuecomment-1998844381
X-GitHub-Login: allgreed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Howdy, just landed in a somewhat similar boat today. For all it matters I'm running MBR / aka legacy.

Upgrading to 2.12 [no rc] didn't quite do the trick for me (that lead to either pre boot menu issues or the same problem, can't remember now). However, **downgrading to 2.06 did**.

So... in terms of managing GRUB2 version it's really as simple as a basic overlay (yes, after reading the module I was thinking it'll not work for whatever reason):
```
  nixpkgs.overlays = [
    (final: prev: {
       grub2 = your_desired_package_goes_here;
    })
  ];
``` 

As for getting the `2.06` - I [did an somewhat ugly hack](https://github.com/allgreed/nixos-config/commit/e1b247dc6923702f814a6098a49d0da2ee86eafd#diff-0c96cbb3b4110e12ea05b55f320dc4b31e769e118ba3c6c7828344d988b4bd39R57) as I was just trying to get it done(tm), obviously just picking an earlier channel or whatever would suffice.

I'm not commenting on the GRUB2 versioning scheme - yes, the newest version older than `2.12` is apparently `2.06`, but they don't go in `0.06` increments, as the previous one is `2.04`.

edit: @madorian may I suggest putting a link on the first Discourse topic to this issue
