From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib: (re-)export all `builtins` functions
Date: Sun, 25 Jan 2026 10:24:30 +0000
Message-ID: <369215.c3796398565@nixpkgs.nixlore.dev>
In-Reply-To: <369215@nixpkgs.nixlore.dev>
References: <369215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369215#issuecomment-3796398565
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when i first opened the issue my thoughts are just dump all builtins to lib, and if there are naming collisions, lib takes precedence

i also think pulling builtin functions into lib's inner scopes is a bad idea (e.g. https://github.com/NixOS/nixpkgs/pull/482743/changes#diff-bce8d418de694b763f9e606ef02c5e51b314f7e4db2a73f4732e56b843bae4d9R6 pulled `builtins. compareVersions` into `lib.versions.compareVersions`). since inner scopes are mostly for the actual implementation and docs, root of `lib` is just re-exporting them. i would rather prefer builtin functions are only exported to the root of lib, and `lib.builtins`

purity doesn't really matter here
