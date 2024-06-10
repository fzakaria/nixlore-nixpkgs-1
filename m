From: "hjkatz" <hjkatz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_bazel=5F7_7.1.2_=E2=86=92_7.3.x?=
Date: Mon, 10 Jun 2024 16:28:59 +0000
Message-ID: <318833.c2158822554@nixpkgs.nixlore.dev>
In-Reply-To: <318833@nixpkgs.nixlore.dev>
References: <318833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318833#issuecomment-2158822554
X-GitHub-Login: hjkatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @NixOS/bazel Can we help prioritize this issue? The Bazel 7.1.* releases have a major functionality bug where remote cache uploads hang indefinitely, see: https://github.com/bazelbuild/bazel/issues/21626 and related issues.

We would normally use a custom derivation where we pass our own `version = 7.2.0` into nixpkgs `bazel/bazel_7/default.nix` but the bazel team upstream changed the lock file format in a minor patch version so now the `tests.nix` do not pass with this strategy.
