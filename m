From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sqlite: 3.48.0 -> 3.50.1
Date: Mon, 12 May 2025 21:43:11 +0000
Message-ID: <398702.c2874272287@nixpkgs.nixlore.dev>
In-Reply-To: <398702@nixpkgs.nixlore.dev>
References: <398702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398702#issuecomment-2874272287
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks @trofi. That pattern is new to me and I wasn't sure whether to use it sparingly versus consistently with the adjacent flags but I went with the latter; if that isn't preferred let me know and I can change it just for `dev`.

I think the current state is very reasonable.

`placeholder` is a way to refer to the derivation's own output within the `nix` expression language. AFAIU there is no other way to create self-referenced strings in `nix` itself. It's fine for final derivations, it's not very easy to write in generic `nix` code or in shell scripts.

I personally find `makeFlags = [ "foo=${placeholder "out"}" ];` way simpler to reason about than `makeFlags = [ "foo=$out" ];` or `makeFlags = [ "foo=$(out)" ];`.
- In `placeholder` case shell code will already have an expanded absolute path.
- While in the other two cases variables will get expanded at shell command invocation time or even later: at `Makefile` evaluation time. Both assume the evaluation context that might not always be true even within a single derivation.

Fun fact: `autotools` also has it's own shell-like evaluation context: https://www.gnu.org/software/automake/manual/html_node/Standard-Directory-Variables.html . For example `--libdir=${exec_prefix}/lib` (if passed as is) would have it's own meaning as well. In `nix` that would look like: `''--libdir=''${exec_prefix}/lib''`
