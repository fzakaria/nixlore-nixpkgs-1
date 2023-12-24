From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qemu: not reproducible
Date: Sun, 24 Dec 2023 10:20:34 +0000
Message-ID: <276440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276440
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building this package multiple times does not yield bit-by-bit identical
results, complicating the detection of Continuous Integration (CI) breaches. For
more information on this issue, visit
[reproducible-builds.org](https://reproducible-builds.org/).

Fixing bit-by-bit reproducibility also has additional advantages, such as
avoiding hard-to-reproduce bugs, making content-addressed storage more effective
and reducing rebuilds in such systems.

### Steps To Reproduce

I have not found the attribute path to this derivation yet, so this one is a bit tricky to reproduce. You can find the diffoscope output at https://reproducible.nixos.org/nixos-iso-gnome-runtime/diff/af85f93675b5aa979ab5b6ce51ca5ba1d9648cbafe7ff6413210d515efe931ff-11751594aeb34399c50edafcc0910034217e7f2bc74997c6859d31fed1b82b88.html , though.

### Additional context

It is interesting to note that the unreproduciblity is in the docs, and this is the `out` of the derivation - perhaps the docs shouldn't be in the `out` in the first place?

Of course, it would still be nice for the docs to be reproducible as well. 

To take one difference from the diff:

```diff
- VHDX.block_size·std:cmdoption·1·system/images.html#cmdoption-VHDX-arg-block_size
+ VHDX.block_size·std:cmdoption·1·system/qemu-block-drivers.html#cmdoption-VHDX-arg-block_size
```

It looks like maybe `VHDX.block_size·std:cmdoption` appears in both `system/images.html` and in `system/qemu-block-drivers.html`, and it is nondeterministic which one makes it into the index? If that's the problem then perhaps that collision should be removed?

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/276440
