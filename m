From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Sun, 27 Oct 2024 18:05:24 +0000
Message-ID: <347194.c2440120671@nixpkgs.nixlore.dev>
In-Reply-To: <347194@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#issuecomment-2440120671
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This confuses me. Why are we still using +=" ..." string concatenation for Phases at all? It seems like all hooks use xxxHooks+=(...) array syntax already, so maybe we should just do the same for Phases separately? Seems to be only preFixupPhases in ~8 files right now.

There used to be a lot of `*Phase+=" somePhase"` before #339117. #339117 also targets `*Phases+=(somePhase)`, but some were not caught up as they are more challenging to discover using regular expression search.

> It seems like all hooks use `xxxHooks+=(...)` array syntax already, so maybe we should just do the same for `Phases` separately?

When `__structuredAttrs = false`, The `preFixupPhases = [ "foo" "bar" ]` will pass to the build script as an environment variable `preFixupPhases="foo bar"`. When someone does `preFixupPhases+=("baz")`, it will be transparently converted to `preFixupPhases+=("foo bar" "baz")`. Such value is semantically wrong but tolerated by the `setup.sh` implementation as it is accessed as `"${preFixupPhases[*]}"`.

We should not rely on such implementation detail of `setup.sh`, but handle the `*Phases` correctly with `prependToVar` and `appendToVar`.
