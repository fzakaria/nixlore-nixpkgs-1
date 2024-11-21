From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Split ant-contrib from ant
Date: Thu, 21 Nov 2024 04:02:38 +0000
Message-ID: <357758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357758
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This involves:
* [x] Identifying which packages depend on the tasks provided by ant-contrib (which probably is very few of the packages which depend on the Ant package) (see "Extras")
* [ ] Making an `ant-contrib` package (built from source would be ideal, but a binary package would be fine for the short-term) (see "Extras")
* [x] Rip out ant-contrib from ant
* [ ] After https://github.com/NixOS/nixpkgs/pull/357162 is merged, add `ant-contrib` in `nativeBuildInputs` of consumers, migrating them to the hook in the process

## Rationale
ant-contrib is distinct from Ant. It shouldn't be included in the stock Ant package.

* It needs to be updated separately.
* When (infrequent) changes occur, it triggers a rebuild of the Ant package and all of its dependencies (causing around 800 rebuilds at the time of writing), even though the actual number of dependencies on ant-contrib is quite small
* Included with the default Ant tasks, potentially introducing surprising behavior (would you expect this third-party package to be included in a build system?).
* It is third-party code that needs to be audited in addition to regular Ant. In its current form, it is an opaque third-party binary blob added in a package for a distinct project.
* Causes difficulties when trying to make Ant build from source, 
    * It can't be built from `ant`'s source, but packages expect it
    * This was encountered in https://github.com/NixOS/nixpkgs/pull/266313#issuecomment-1863349243, and is presumably one of the reasons that the PR was abandoned
* ant-contrib should be built from source; trying to modify the current derivation to build it from source would be complicated.

## Extras

Here is a list of Ant's dependents which contain the `antcontrib` string in their `src`s: https://gist.github.com/tomodachi94/99ab6c3e1544a89a85df26835313f6dc

And a from-source derivation for `ant-contrib` (not including ripping out `ant-contrib` from `ant`): https://gist.github.com/tomodachi94/209a19660f30637de4bc1aaeb57a7984

---
GitHub: https://github.com/NixOS/nixpkgs/issues/357758
