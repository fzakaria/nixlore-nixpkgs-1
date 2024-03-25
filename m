From: "Strum355" <Strum355@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 7.0.2 -> 7.1.0
Date: Mon, 25 Mar 2024 12:53:14 +0000
Message-ID: <295615.c2017936957@nixpkgs.nixlore.dev>
In-Reply-To: <295615@nixpkgs.nixlore.dev>
References: <295615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295615#issuecomment-2017936957
X-GitHub-Login: Strum355
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `7.1.1` has been released: https://github.com/bazelbuild/bazel/releases/tag/7.1.1

7.1.1 changed the format of MODULE.bazel.lock in a way thatd require a lot more work in https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/build-managers/bazel/bazel_7/bazel-repository-cache.nix, unless we want to take a hit in closure size by fetching everything instead of only a subset that this function does.
Although Im seeing this behaviour already with cpp-test-MODULE.bazel.lock (hence why I saw cpp tests fail locally I believe), so Im not sure what our next step should be
