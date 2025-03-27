From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix withCFlags
Date: Thu, 27 Mar 2025 07:37:16 +0000
Message-ID: <393458.r2720114598@nixpkgs.nixlore.dev>
In-Reply-To: <393458@nixpkgs.nixlore.dev>
References: <393458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393458#pullrequestreview-2720114598
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I remember reading a discussion somewhere, but can't find the source right now, where it was argued that `env` should only contain strings, not lists etc. - the "caller" should make sure to turn lists into strings already.

In general, we should analyze the case of `NIX_CFLAGS_COMPILE` and decide whether it really is supposed to be an environment variable (because it needs to be passed on to other processes than stdenv) or whether it is actually an argument to stdenv / hooks only. Then we should standardize on **one** way to call it.

I suspect that it should not really be an environment variable, but people think it is, because of its capitalized spelling.
