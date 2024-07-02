From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: warn if clang's `--target` option is used on a wrapped compiler
Date: Tue, 02 Jul 2024 07:09:46 +0000
Message-ID: <323869.c2202126695@nixpkgs.nixlore.dev>
In-Reply-To: <323869@nixpkgs.nixlore.dev>
References: <323869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323869#issuecomment-2202126695
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disagree with this change.  Upstreams rightly expect to be able to use Clang with custom targets (at least with some, like bpf).  They probably do not expect Clang to have a full cross sysroot set up, but they do expect it to work for targets that don't need that, and it's valid of them to expect that.

How about this?  If a custom target is used, we exec the unwrapped compiler, to make it as likely as possible that simple uses with no libraries will work.  Additionally, if it's not on a list of targets we consider safe (which should definitely include bpf and probably also wasm but not wasi), we warn before execing?
