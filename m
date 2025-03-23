From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ko: 0.15.4 -> 0.17.1
Date: Sun, 23 Mar 2025 13:01:04 +0000
Message-ID: <390325.c2746200599@nixpkgs.nixlore.dev>
In-Reply-To: <390325@nixpkgs.nixlore.dev>
References: <390325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390325#issuecomment-2746200599
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
>    > --- FAIL: TestGoBuildWithKOCACHE (5.82s)
>    >     gobuild_test.go:1062: Build() = build: go build: exit status 1: # runtime/cgo
>    >         gcc: error: unrecognized command-line option '-m64'
> ```
> 
> `TestGoBuildWithKOCACHE` tries to build for "all arch" from ko. This fails on aarch64 it seems because it's not the "correct" gcc (or something is missing), not sure how to tell nixpkgs to add it during the tests. (see [confluentinc/confluent-kafka-go#898 (comment)](https://github.com/confluentinc/confluent-kafka-go/issues/898#issuecomment-1704003644) or https://forum.golangbridge.org/t/cross-compiling-go/34372 maybe ?)

Does setting `env.CGO_ENABLED = 0;` help?
