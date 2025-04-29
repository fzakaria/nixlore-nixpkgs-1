From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.copilot: 0.1.27->0.2.0
Date: Tue, 29 Apr 2025 05:48:12 +0000
Message-ID: <401943.c2837529919@nixpkgs.nixlore.dev>
In-Reply-To: <401943@nixpkgs.nixlore.dev>
References: <401943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401943#issuecomment-2837529919
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this bump contain breaking changes? If so, we have to defer the merge. See #390768

I would posit that since:

1. This package is a leaf package, no other depends on it, AFAIK
2. The previous version was not even a release (`0-unstable-2024-12-28`, compared to the proposed `0.2.0`)
3. and perhaps most importantly, the change does not seem to be a breaking change at all. Perusing [the release notes](https://github.com/copilot-emacs/copilot.el/releases), I could only find two mentions of deprecations, and in both cases the deprecation in question was not of some `emacs-copilot.el` construct, but rather an API change on the LSP server they consume, so I guess that's why @DamienCassou commented that "I didn't have to change anything and things just worked for me."

our users are better served by providing them with the update, even if it means that they have to tweak a config, which might not be even necessary.

Thoughts, @jian-lin, @DamienCassou ?

(Ah, @DamienCassou, remember to push the commit that drops `replaceVars`, seems to have fallen through the cracks. Merci !)
