From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchPypiLegacy: pass NETRC via impureEnvVars if inPureEval
Date: Wed, 14 Aug 2024 00:01:17 +0000
Message-ID: <334059.c2287441616@nixpkgs.nixlore.dev>
In-Reply-To: <334059@nixpkgs.nixlore.dev>
References: <334059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334059#issuecomment-2287441616
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm only not accepting due to the NETRC attr being added twice.

That was a subtle bug. We should indeed only add it once, and only when not in pure eval.
In impure eval `NETRC` comes from `builtins.nixPath`.
In pure eval `NETRC` comes from the sandbox environment.
