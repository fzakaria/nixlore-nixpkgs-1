From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should options mentioned in old release notes have to be up to date?
Date: Thu, 17 Jul 2025 15:52:11 +0000
Message-ID: <385073.c3084581060@nixpkgs.nixlore.dev>
In-Reply-To: <385073@nixpkgs.nixlore.dev>
References: <385073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385073#issuecomment-3084581060
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd argue that old release notes should be purged from master. Each branch should only have the release notes for the current release.

This also helps those release notes getting out of sync over time. For example, the following two are not the same:
- https://nixos.org/manual/nixos/unstable/release-notes#sec-release-25.05
- https://nixos.org/manual/nixos/stable/release-notes#sec-release-25.05

```
git diff -u upstream/release-25.05..upstream/master nixos/doc/manual/release-notes/rl-2505.section.md
```

Will also show differences. Ignoring the many removal of `options.html`, there are plenty more. Thus it's really unclear which version of those release notes is considered "correct".

cc @MattSturgeon @NixOS/nixos-release-managers
