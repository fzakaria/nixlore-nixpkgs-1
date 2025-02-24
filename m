From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] noBrokenSymlinks: check for unreadable symlinks
Date: Mon, 24 Feb 2025 02:27:16 +0000
Message-ID: <380683.c2677311851@nixpkgs.nixlore.dev>
In-Reply-To: <380683@nixpkgs.nixlore.dev>
References: <380683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380683#issuecomment-2677311851
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oof.

Here are three opinions I hold:

- hooks should be idempotent
- broken symlinks (unreadable, dangling, or reflexive) are a correctness issue
- hooks should not introduce correctness issues

I don’t think it makes sense to split the unreadable symlink check into its own hook. Instead, I think we should run the broken symlink hook before the others.

Thoughts?

As a greater issue which I don’t think we need to address now: moving the hook earlier means it doesn’t help if a hook which runs later introduces broken symlinks. As a fix for that, if hooks are idempotent, you can run them repeatedly. But this is a problem for later.
