From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: remove references also in CA-derivations
Date: Mon, 25 Nov 2024 18:14:51 +0000
Message-ID: <354451.c2498722381@nixpkgs.nixlore.dev>
In-Reply-To: <354451@nixpkgs.nixlore.dev>
References: <354451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354451#issuecomment-2498722381
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still don't believe it to be a _check_ but an actual _removal_ of build-outputs from the output. Just not for `ca-derivations`

No:

```
yuyuko:~
❭ nix build --impure --expr 'with import (builtins.getFlake "nixpkgs") { }; runCommand "test" { disallowedReferences = [ hello ]; } "echo ${hello} > $out"'
error: output '/nix/store/9w54wmf6pxxz9hf3ddzz50wdmb5ypjvc-test' is not allowed to refer to the following paths:
         /nix/store/ihc48rywbj8ymmjdb2gypyfzhw8yf8zq-hello-2.12.1
```

> Agreed. Although I believe ca-derivations to be an important experimental feature, which we should try to make it work. The sprinkles are rather few anyway.

They are sprinkles that subvert the very purpose of the mechanism they are trying to fix. If you add `remove-references-to` on top of `disallowedReferences`, it’s the same as *just removing the `disallowedReferences`*, except with more code and more confusion. And we should not remove `disallowedReferences` checks just because CA derivations exposes a very broken Nix design decision that we haven’t worked around. At most, we could conditionalize `disallowedReferences` on CA derivations, but if we have to do that it should be done in `stdenv.mkDerivation`. I strongly believe the previous PRs should be reverted, as they are misleading and break `disallowedReferences`.
