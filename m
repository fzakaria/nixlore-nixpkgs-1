From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dotnet: June 2025 releases
Date: Thu, 12 Jun 2025 13:10:01 +0000
Message-ID: <415968.rc2142698162@nixpkgs.nixlore.dev>
In-Reply-To: <415968.rc2142680044@nixpkgs.nixlore.dev>
References: <415968@nixpkgs.nixlore.dev> <415968.rc2142680044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415968#discussion_r2142698162
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/10/deps.json b/pkgs/development/compilers/dotnet/10/deps.json

It was an error:

```
              depsFiles=(./src/*/deps.json)

              jq . $(nix-build ${toString ./combine-deps.nix} \
                --arg list "[ ''${depsFiles[*]} ]" \
                --argstr baseRid ${targetRid} \
                --arg otherRids '${lib.generators.toPretty { multiline = false; } otherRids}' \
                ) > deps.json
```

It found no deps files, but nullglob isn't set, so it passes an invalid path to `nix-build`, and the error isn't propagated properly due to the substitution.

I'll clean up the error handling, but I'm not sure what's up with the missing deps files yet.  They might have just moved around, but it's possible that the hooks to generate them got broken.
