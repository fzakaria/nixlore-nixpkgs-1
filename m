From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pulumi: 3.156.0 -> 3.162.0
Date: Fri, 11 Apr 2025 12:42:40 +0000
Message-ID: <393740.c2796809937@nixpkgs.nixlore.dev>
In-Reply-To: <393740@nixpkgs.nixlore.dev>
References: <393740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393740#issuecomment-2796809937
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I assume this build failure is because of race condition in parallel tests.

https://github.com/pulumi/pulumi/blob/12364620df53eabd419c38d8f88a00081be87552/pkg/codegen/go/doc_test.go#L81

Notice the `pkg` is shared between parallel tests that set `pkg.Language`.
