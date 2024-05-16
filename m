From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] build-support/php: init new builder `php.buildComposerWithPlugin`, refactor `php.packages.composer`, etc
Date: Thu, 16 May 2024 14:50:01 +0000
Message-ID: <312231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312231
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refactor `composer` to remove the use of `buildComposerProject` in it, so it doesn't use `composer-local-repo-plugin`, leaving us a total freedom to improve how derivation like `composer-local-repo-plugin` are handled.

This was a necessary evil to make `php.buildComposerWithPlugin` works correctly, or else we end up in infinite recursion due to the fact that `composer-local-repo-plugin` require `composer` which requires `composer-local-repo-plugin`... We should have done that from the beginning.

The Composer plugin `composer-local-repo-plugin` is now built using `php.buildComposerWithPlugin`.

This PR doesn't update the `vendorHash`, it's just some refactoring and cleaning.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/312231
base-commit: ffffde07176e6559f501c3e444677822f2cc2e71
