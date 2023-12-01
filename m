From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: 2.2.1 -> 2.2.2, zfs_2_1: 2.1.13 -> 2.1.14
Date: Fri, 01 Dec 2023 20:03:01 +0000
Message-ID: <271328.c1836705775@nixpkgs.nixlore.dev>
In-Reply-To: <271328@nixpkgs.nixlore.dev>
References: <271328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271328#issuecomment-1836705775
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did run the zfs test suite on both x86_64 and aarch64 for 2.1 and 2.2,

Just to be clear, I am talking about https://github.com/openzfs/zfs/tree/master/tests. Not the NixOS tests. But if we were talking about the same thing, awesome!

Alright, here's my checklist in general:

- ZFS test suite (it's not always run by upstream on the staging branches and… not everything has a test in the test suite alas.)
- Scrolling over the delta of commits
- In case of changes of kernel version, verifying the issue tracker for known potential regressions
- In case of changes of kernel version, checking what was changed for compat (sometimes, the patch is badly done, e.g. leak memory)
- When a release has a lot of changes, I roll it out on some of my production deployments, my "test" deployment is usually a 80TB (raw) ZFS cluster of ~90 disks, containing a mix'n'match of raidz1, raidz2, mirrors with small vdevs and big vdevs, some vdev were constructed and extended, some vdev contains already failed disks and replaced disks, it's full of SAS HDD plugged over SAS HBA 6Gbps. Not anyone can afford such a setup, so I recommend to, at least, build a "test" ZFS cluster with file images in some virtual machine or something, this can help test the logical stuff, not the physical+logical stuff. And ensure you accumulate state, failures and what not in there to have a "realistic" setup that our NixOS tests cannot replicate as they always start afresh.

In the case of this particular ZFS 2.1.x change, we are in a context where we had this SEEK_HOLE bug for a while lurking around:

(a) I would verify that the new ZFS 2.1.x has a regression test for this SEEK_HOLE, Gentoo has a reproducer for it AFAIK (it was even transferred over bcachefs and other filesystems as it seems to be quite the pitfall).
(b) I would look at the extra commits that are not fixing the SEEK_HOLE bug, e.g. https://github.com/openzfs/zfs/commit/1ca531971f176ae7b8ca440e836985ae1d7fa0ec to avoid introducing another subtle bug and creating further data bugs. That's why grabbing **only** the patch was a safe way because we know for sure what does it produce and care should be taken whenever ZFS releases a "bug fixing" release in urgency, given what we went through recently.

You will notice that https://github.com/openzfs/zfs/commits/zfs-2.1.14-staging does not contain the 2.1.14 commit, which makes me dubious about whether the ZFS test suite was run for the 2.1.14 release.
