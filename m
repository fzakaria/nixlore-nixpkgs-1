From: "name-snrl" <name-snrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] bazel_7: init at 7.0.0
Date: Wed, 20 Dec 2023 19:17:33 +0000
Message-ID: <262152.c1865007861@nixpkgs.nixlore.dev>
In-Reply-To: <262152@nixpkgs.nixlore.dev>
References: <262152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262152#issuecomment-1865007861
X-GitHub-Login: name-snrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@layus Hello, when I tried to use `bazel-repository-cache.nix` without passing the `requiredDepNamePredicate` argument, it threw an error that the value is a set, while a string was expected. The problem is in `_main~bazel_bazel_build_deps~workspace_repo_cache`, because sha256 here is an object with the pair `archive -> hash`, instead of str.

I don't know how to fix this in a better way or if it should be done. But I figured it should be reported.
