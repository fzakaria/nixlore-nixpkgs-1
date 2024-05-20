From: "locallycompact" <locallycompact@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_haskell_generic-builder:_fix_issues_with_GHC=5F?= =?utf-8?q?PACKAGE=5FPATH_in_checkPha=E2=80=A6?=
Date: Mon, 20 May 2024 16:13:47 +0000
Message-ID: <311912.c2120768236@nixpkgs.nixlore.dev>
In-Reply-To: <311912@nixpkgs.nixlore.dev>
References: <311912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311912#issuecomment-2120768236
X-GitHub-Login: locallycompact
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this related to this bug that has started showing up for me? I tried both as it was and with https://github.com/NixOS/nixpkgs/pull/312859

```
       > /nix/store/5b754nfcq4r0nx6cd9ja0mhdwy3bwcac-primitive-0.9.0.0/nix-support:
       > propagated-build-inputs: /nix/store/ny78cq2afsibchban97zby8ja0acd5dw-assoc-1.1/nix-support/propagated-build-inputs
       > /nix/store/9b15ff3152pv5j255qda5c1lapq7ghg7-vector-stream-0.1.0.1/nix-support:
       > propagated-build-inputs: /nix/store/ny78cq2afsibchban97zby8ja0acd5dw-assoc-1.1/nix-support/propagated-build-inputs
       > /nix/store/9b15ff3152pv5j255qda5c1lapq7ghg7-vector-stream-0.1.0.1/nix-support:
       > propagated-build-inputs: /nix/store/ny78cq2afsibchban97zby8ja0acd5dw-assoc-1.1/nix-support/propagated-build-inputs
       > rm: cannot remove '/nix/store/a43qiq0vap2vzzcvdq72s4nasxa5x3j7-ghc-9.10-with-packages/lib/ghc-9.10/lib/package.conf.d/package.cache.lock': No such file or directory
```

From: https://gitlab.horizon-haskell.net/package-sets/horizon-core/-/jobs/1441142

reproduction:

```
nix develop 'git+https://gitlab.horizon-haskell.net/package-sets/horizon-core?ref=build-env-bug#lens.env'
```
