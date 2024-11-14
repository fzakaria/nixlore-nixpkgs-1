From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bazel_7: 7.4.0 -> 7.4.1
Date: Thu, 14 Nov 2024 00:37:43 +0000
Message-ID: <355723.c2475110157@nixpkgs.nixlore.dev>
In-Reply-To: <355723@nixpkgs.nixlore.dev>
References: <355723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355723#issuecomment-2475110157
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like build with `enableNixHacks=true` was broken on 7.3.1 update too, and there's no test on `bazel_7` itself that checks that. The only package using `buildBazelPackage` with `bazel = bazel_7` seems to be `fcitx5-mozc`.

So that's indeed a regression but small-scale. Patch needs to be updated, originally the conflicting part about markers seems to be coming from https://github.com/NixOS/nixpkgs/pull/186106 Not yet sure what's it should do and how to do it on latest bazel codebase, will try to have a look
