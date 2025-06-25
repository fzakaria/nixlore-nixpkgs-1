From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-mono: build from source
Date: Wed, 25 Jun 2025 14:59:48 +0000
Message-ID: <349612.c3005113545@nixpkgs.nixlore.dev>
In-Reply-To: <349612@nixpkgs.nixlore.dev>
References: <349612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349612#issuecomment-3005113545
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Considering low upstream activity, should I update the PR to use the latest commit? In particular, [JetBrains/JetBrainsMono#702](https://github.com/JetBrains/JetBrainsMono/pull/702), which is quite critical for me, still has zero activity. I've been using it as a locally included patch for quite a while, but it might make sense to provide it on nixpkgs along with other updates. And maybe look into other PRs there that are open without any activity from upstream maintainers.

That could make sense. Alternatively maybe this could be done in a followup PR, to make it easier to get _this_ one merged sooner?

If we were to update to follow git, would it be worth having a variant of the package? E.g. we could add some conditions/args to the package impl and add a `jetbrains-font-git` attribute to `all-packages.nix` that overrides the base package (or uses `callPackage` with different args)

```nix
jetbrains-font-git = jetbrains-font.override {
  followGit = true;
}
```

We'd definitely want a `passthru.updateScript` at that point, too.
