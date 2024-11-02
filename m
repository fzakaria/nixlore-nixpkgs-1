From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: fix `hardeningEnable` with `__structuredAttrs = true;`
Date: Sat, 02 Nov 2024 17:46:42 +0000
Message-ID: <353131.c2453060423@nixpkgs.nixlore.dev>
In-Reply-To: <353131@nixpkgs.nixlore.dev>
References: <353131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353131#issuecomment-2453060423
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > putting structuredAttrs checks all over the place
> 
> Couldn't this be achieved by simply unconditionally manually converting `NIX_HARDENING_ENABLE` to space-separated strings somewhere in mkDerivation 

So essentially this PR minus the `lib.optionalAttrs __structuredAttrs` in

```
  env = (attrs.env or {}) // lib.optionalAttrs __structuredAttrs {
    NIX_HARDENING_ENABLE = builtins.concatStringsSep " " enabledHardeningOptions;
  };
```

(and then remove the other `NIX_HARDENING_ENABLE = enabledHardeningOptions;` line / block)

Yeah, that should work as well, I guess?

> and avoid needing to add a check to our wrapper scripts?

Well, the idea would be to avoid checks in bash scripts, too, see discussion in #353142.

But treating `NIX_HARDENING_ENABLE` as an environment variable (which can only be string both with and without structuredAttrs) instead of as a "derivation argument" (not sure about the right term here) is certainly less invasive?
