From: "Strum355" <Strum355@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 7.0.2 -> 7.1.0
Date: Wed, 13 Mar 2024 18:05:32 +0000
Message-ID: <295615.c1995217266@nixpkgs.nixlore.dev>
In-Reply-To: <295615@nixpkgs.nixlore.dev>
References: <295615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295615#issuecomment-1995217266
X-GitHub-Login: Strum355
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I enter the environment with nix-shell -A and run the process manually to update the lockfile then copy that new version. Nothing much smarter sadly. IMO we should use better projects for tests. These examples are not updated very frequently.

Not sure if I did it right, presumably not as `nix-build . -A bazel_7.tests` fails with errors including:
```
ERROR: /build/bazel_home/.cache/bazel/_bazel_nixbld/2898b59ac5a61dc07e72b28a0e3fa2ab/external/local_config_platform/BUILD.bazel:4:9: @@local_config_platform//:host depends on @@platforms//os:linux in repository @@platforms which failed to fetch. no such package '@@platforms//os': java.io.IOException: Error downloading [https://github.com/bazelbuild/platforms/releases/download/0.0.7/platforms-0.0.7.tar.gz] to /build/bazel_home/.cache/bazel/_bazel_nixbld/2898b59ac5a61dc07e72b28a0e3fa2ab/external/platforms/temp18254770786369221115/platforms-0.0.7.tar.gz: Unknown host: github.com
```
