From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Thu, 15 May 2025 18:01:51 +0000
Message-ID: <406825.rc2091716272@nixpkgs.nixlore.dev>
In-Reply-To: <406825.rc2090371630@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev> <406825.rc2090371630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2091716272
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -58,11 +58,13 @@ jobs:
>              --arg chunkSize 10000
>            # If it uses too much memory, slightly decrease chunkSize
>  
> +          nix-store --export "$(readlink result)" | gzip -n -9 > eval.nar.gz
> +

> So depending on how close the pinned CI Nixpkgs is to the Nixpkgs checkout being eval'd,

I understand that pinned nixpkgs and checkout nixpkgs are different and can have different versions of tools.

Also note, though: Each nixpkgs checkout has **exactly one** pinned nixpkgs. It's in the code - it's pinned after all.

> there's a good chance the eval drvs dependencies will be pulled in as _requisites of the eval output itself_,

The eval output itself is a nix store path. It contains a JSON file with the evaluated outpaths.

The JSON file will be the same, no matter which pinned nixpkgs is used. Also, the JSON file will **not** contain any references to the pinned tools, no matter how big the drift is.

Yes, the hash for the eval output would change, that's true, because the tools used to create it are different. Unless the store is content-addressed, ofc.

But how is that relevant? This would only matter, if you wanted to compare paths with two different pinned nixpkgs. But when changing the pin, you're already changing the nixpkgs checkout. Thus, by definition, it doesn't make sense to make that comparison, for the purpose of the release checks, right?

Since we're only passing the JSON file around, how is the difference in store path hash relevant?

> by virtue of the paths being mentioned, which is why we need to obfuscate them.

What exactly is meant by "obfuscating"?
