From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should options mentioned in old release notes have to be up to date?
Date: Fri, 18 Jul 2025 18:50:45 +0000
Message-ID: <385073.c3090375154@nixpkgs.nixlore.dev>
In-Reply-To: <385073@nixpkgs.nixlore.dev>
References: <385073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385073#issuecomment-3090375154
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Taking a step back, what we really need:
- A way to describe *what* changes, in a way that:
  - is an atomic unit together with the change itself,
  - is reviewable (with diff + suggestions),
  - is still editable later,
  - is structured enough to be consumed by the docs build\*
  - has a single source of truth
- A way to find out *when* a change happened, ideally in a way that:
  - doesn't require special handling for backporting,
  - automatically ensures a change only appears once (for the first version) in the release notes

\*Although, it's not unthinkable to structure it even more, with some kind of metadata, to allow hooking this up with other communication channels like https://discourse.nixos.org/t/breaking-changes-announcement-for-unstable/17574 etc.

---

Let me try again:
- We keep the docs build for all older versions up and link to those from a central place.
- Each version of the docs only contains the release notes for the same release.
- one file per change in a non-version-specific folder like `doc/release-notes/<my-change>.json|.md` or so.
- when we build the docs for release X, we take the source for release X - 1 as input as well.
- for every change, we identify whether the respective file was present in release X - 1 already:
  - if yes, we ignore it.
  - if no, we include it in release X' release notes.
- when a release turns EOL, we delete all change files that were included in that release's changelog from *future* branches only. Thus, when 24.11 is EOL, we delete the related change files from 25.05 and master.

This means in practice:
- change files will be committed together with the change on master, without any need to decide whether they will be backported or not.
- they can be backported without adjustments (they stay in the same location).
- in edge-cases, they can be modified only in the back-branch
- the back-branch is automatically the source of truth for those in both branches
- change files can be edited easily
- there is only ever a single copy of the release notes up from the same branch / source of truth.
- the links in these release notes always point to the current release's docs and thus don't need adjustment.
