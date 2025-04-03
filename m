From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Thu, 03 Apr 2025 17:50:14 +0000
Message-ID: <385143.rc2027487914@nixpkgs.nixlore.dev>
In-Reply-To: <385143.patch.c6fcd89a431d@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev> <385143.patch.c6fcd89a431d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#discussion_r2027487914
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -4,6 +4,8 @@
> 
> +- The concept of desync was added to the `autoUpgrade` module. This allows people who use channels to update their system even if some of their packages do not build with the latest channel version. This works especially nicely with declarative containers. See [`system.autoUpgrade.desync`](options.html#opt-system.autoUpgrade.desync) for more details.

IMO the release note should at least _hint_ that there are potential footguns, given how much discussion they've had in this PR.

Here's an alternative wording suggestion:

```suggestion
- A `desync` option has been added to the `system.autoUpgrade` module, which allows upgrading the system's channels even when not all installed packages can be built. This works by continuing to track the problematic channel's previous revision, which is used for packages that are broken on the newer revision. Having multiple revisions of a channel can potentially lead to other issues, however many of these can be avoided by using declarative containers. See [`system.autoUpgrade.desync`](options.html#opt-system.autoUpgrade.desync) for more details.
```
