From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Limit tests to platforms supported by a package by default
Date: Sun, 13 Oct 2024 02:13:06 +0000
Message-ID: <348182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348182
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I've noticed in various situations that the CI tries to execute tests on platforms which are not supported by the package. That leads to unnecessary evaluation attempts and ultimately errors in the CI summary of a pull requests. One of my recent examples is Redmine.

However, I've just learned that tests may be limited to specific platforms with `handleTestOn` in `nixos/tests/all-tests.nix`. By using that, it seems, the CI won't even try to run the tests on an unsupported platform and the unsupported platform is just marked as successful in the summary.

Now, I'm wondering why `handleTest` doesn't use the platforms supported by a package as default. For example, without the limitation I've done in https://github.com/NixOS/nixpkgs/pull/348178 the CI will try to test Redmine on Darwin platforms even if they are not supported by the Redmine package.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/348182
