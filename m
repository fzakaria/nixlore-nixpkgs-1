From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.getExe, writeTextFile, makeScriptWriter: allow `lib.getExe` to return the store path of bare scripts
Date: Sat, 12 Jul 2025 12:00:52 +0000
Message-ID: <424558.c3065128681@nixpkgs.nixlore.dev>
In-Reply-To: <424558@nixpkgs.nixlore.dev>
References: <424558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424558#issuecomment-3065128681
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think deprecate necessarily, because they are useful for exactly the purpose you gave - they are a primitive for constructing store objects that is handy when you are inloning them in a specific known context. But discourage them as the default, yes - especially in any case where you are making an interchangeable package that you expect other code to be able to understand.

Can you give an example of when it's more convenient to use the raw store path builders *and* you really want it to be able to be processed genetically by other code? As I said, basically everything which cares about executables and `$PATH` rightly assumes a standard layout, so we would have to change much more than `lib.getExe` if we wanted to widen what counts as a package of a program. Not being able to compute things about derivation outputs at eval time is a general Nix issue, and why being able to look at metadata like `meta.mainProgram` to ensure a package expects to be consumed in the standard format is valuable.
