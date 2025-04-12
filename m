From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: add outputCheck for llvmPackages.llvm.lib
Date: Sat, 12 Apr 2025 15:33:08 +0000
Message-ID: <396419.c2798877075@nixpkgs.nixlore.dev>
In-Reply-To: <396419@nixpkgs.nixlore.dev>
References: <396419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396419#issuecomment-2798877075
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only thing on top is the buildEnv part to put the jit library back in, right? If so, I agree.

We actually have a small build happening, too - because of makeWrapper / `withProgram`. Thus I kept the `postgresql_jit` as-is, and only moved `postgresqlJitPackages` and friends to an alias, hoping that this makes them "disappear" from rebuild numbers (?).
