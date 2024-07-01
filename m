From: "lromor" <lromor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The cause of reproducibility problem of bazel build in jaxlib
Date: Mon, 01 Jul 2024 08:38:09 +0000
Message-ID: <321920.c2199566473@nixpkgs.nixlore.dev>
In-Reply-To: <321920@nixpkgs.nixlore.dev>
References: <321920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321920#issuecomment-2199566473
X-GitHub-Login: lromor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, my bad, those dependencies are fetched only by the rules_python internal deps so they shouldn't be pulled.
I think this is to blame: https://github.com/grpc/grpc/blob/master/bazel/grpc_extra_deps.bzl#L24 and grpc gets pulled by at least: https://github.com/openxla/xla/blob/main/workspace0.bzl#L52
