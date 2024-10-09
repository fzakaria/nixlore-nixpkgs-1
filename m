From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ceph filestore is unsupported
Date: Wed, 09 Oct 2024 13:13:39 +0000
Message-ID: <347485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347485
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

Ceph's Filestore (as opposed to the default Bluestore) is [declared unsupported in Reef onwards (infobox at the top)](https://docs.ceph.com/en/squid/rados/configuration/filestore-config-ref/), which is the version prior to the current one.
This means that as soon as Quincy goes EoL (which should be soonish according to the [Ceph release cycle](https://docs.ceph.com/en/latest/releases/) at time of writing) there will be no version with Filestore being supported (it's still there, just not supported).
Also, NixOS hasn't shipped a version with Filestore supported for about a year (since #247849) at time of writing.

**Important**: this *only* affects the OSDs running Filestore. OSDs running Bluestore, as well as any other daemons (mgr, mds, etc.) or clients (kernel cephfs, fuse, krbd, qemu, radosgw, etc.) are entirely unaffected. If your client is NixOS and your cluster runs on anything else (cephadm, rook, or just another distro) then that's out of scope. This is only about NixOS providing Ceph clusters with Filestore OSDs via the nixpkgs package.

## Proposal

Considering that we have tests for Filestore I think there's definitely merit in keeping it as long as it works, however it seems reasonable to figure out what to do when it stops working, not just for maintainers but users too.

The first thing to propose is data gathering; *for example* adding a note to the 24.11 changelog (which contains the announcement for Ceph 19.2.0 already) reminding users that Filestore is unsupported and asking users of Filestore to chime in in this issue and tell us that they're using Ceph's Filestore.
Other more or less intrusive suggestions welcome of course.

Based on the above feedback a plan can be drafted on what to do if any of the following happen (feel free to expand that list):

- upstream Ceph axes Filestore (IMHO unlikely, but if worse comes to worst)
- Filestore fails to compile or its tests fail while Bluestore still works, and fixing is non-trivial

If nobody responded that they are using Filestore then a potential axing of it, that NixOS can do little about, becomes straightforward; just update as usual.
If people are using Filestore still then precautions should be taken (IMHO), such as adding a parameter to the package to make Filestore optional (while still defaulting to true of course), have users of Filestore specify that parameter explicitly so if Filestore is gone NixOS can err out gracefully for those who have it enabled.
This avoids the scenario where a user updates nixpkgs and suddenly their Ceph cluster lacks its required storage backend, instead getting a Nix error, compilation error, and ideally a message pointing them to a nixpkgs issue, thereby failing the upgrade for the user during the build, not the switch phase so to say.
There are probably better ways using additional meta packages (which would be identical due to the default, thus causing minimal additional CI load) so they can be marked as broken, but that's out of my area of expertise, feel free to discuss this.

In the case that Filestore fails to compile or the tests break or something, thanks to Nix being reproducible this *should* (!) at most be an update blocker, potentially blocking something like 19.2.2 ⇒ 19.2.3.
Given that these are bugfixes, having a rough number of users who use Filestore could help make a decision on whether to pass on the update or put effort into fixing it.
As there *are* tests for this it's unlikely that this will go unnoticed, even if a dependency being updated causes trouble.
Either way we've seen problems like with the 18.2.4 release where some security related packages have been out of date (read: had CVEs) in Ceph where their affected security related properties were not utilized so it wasn't an immediate issue, however it makes packaging tedious.
For these cases the above described meta packages would also come in handy, by allowing nixpkgs to switch the default and have the unaffected version be marked as broken/insecure/etc..

The primary reason to bring this up *now* is because 24.11 is being released and getting this in the release notes would be an easy way to inform users, and also switching to such a meta package style would mean that at the time Filestore causes trouble (if ever! I'm fine with a "we'll burn that bridge when we get there" approach) there would have already been a breaking change with user information that allowed everyone to safeguard against this, so the fallout would be reduced to minor packaging changes with no breaking changes for those that read the release notes (or related documentation, that I don't think we really have at time of writing? not sure).

## Checklist

- [ ] consensus on whether or not preparations should be made (read: figure out the rest of this checklist, whether some points should be dropped or added, etc.)
- [ ] add to release notes that users of Filestore kindly leave a message here (?)
- [ ] add feature flag or meta packages (?)
  - [ ] add to release notes
  - [ ] add to documentation (?)

## Maintainer Pings

- @adevress
- @alexanderkjeldaas
- @johanot
- @krav
- @nh2

## Useful Links

[latest Nixpkgs manual]: https://nixos.org/manual/nixpkgs/unstable/
[latest NixOS manual]: https://nixos.org/manual/nixos/unstable/
[nixpkgs-source]: https://github.com/NixOS/nixpkgs/tree/master/doc
[nixos-source]: https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual
[open documentation issues]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22
[open documentation pull requests]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+documentation%22%2C%226.topic%3A+documentation%22

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/347485
