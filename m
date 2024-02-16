From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildBazelPackage: fetchAttrs: ${name}-deps.tar.gz is platform-dependent
Date: Fri, 16 Feb 2024 11:58:43 +0000
Message-ID: <289016.c1948260984@nixpkgs.nixlore.dev>
In-Reply-To: <289016@nixpkgs.nixlore.dev>
References: <289016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289016#issuecomment-1948260984
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As long as there are binary native dependencies being pulled in

Depends on whether bazel puts them in different prefixes/includes hashes in the names.

> How is the situation when cross-compiling? Does buildBazelPackage support fetching dependencies for arbitrary target platforms?

I've been told this might be just the difference between `bazel query` and `bazel cquery` but _I don't know the first thing about this, and I don't actually want to_

> Personally, I tend to a somewhat different perspective, preferring to track down these dependencies and to replace them by Nix packages integrated using --override_repository

Yes, I think this is the only long-term sustainable solution. In particular, I'd like to see this as described in https://github.com/NixOS/nixpkgs/issues/289015. However, I don't believe this is realistic without cooperation on the Bazel developers' side (although layus did [say](https://fosdem.org/2024/schedule/event/fosdem-2024-3061-packaging-bazel-and-bazel-based-packages/) nixpkgs effectively maintains a fork of Bazel...)
