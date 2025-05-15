From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Thu, 15 May 2025 18:36:16 +0000
Message-ID: <406825.rc2091764945@nixpkgs.nixlore.dev>
In-Reply-To: <406825.rc2090371630@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev> <406825.rc2090371630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2091764945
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

No, it doesn't.

You are saying that drv paths from the pinned nixpkgs tooling are leaking into the JSON file. Correct?

So assume this:
- On April 10, we updated the pinned nixpkgs revision. `nix` will have hash `AAAA` there.
- At some point inbetween we have a staging-next merge. Most likely `nix` will now have hash `BBBB`.
- On May 12 or so, the nixpkgs-unstable channel advances. It contains `nix` `BBBB`.
- On May 13 somebody pushes to master and eval runs. The outpaths JSON file contains:
  - `nix` with hash `BBBB`, because it's an attribute (we agree on that)
  - `nix` with hash `AAAA`, because it's part of the tooling that creates the file (that's what you're saying, I disagree)
- On May 14, you update the pin to the last nixpkgs-unstable from May 12. A merge commit is created and the PR runs on it. This outpaths JSON file contains:
  - `nix` with hash `BBBB`, because it's an attribute (we agree on that)
  - Another `nix` with hash `BBBB`, because it's part of the tooling (as above, we disagree). If the duplicate was removed, that's another variation with the same outcome.

Now we compare the two outpaths JSON files. According to me, there is no difference, because only BBBB is in both, they match 0 rebuilds.

But according to you, `AAAA` is now missing. So there should be at least 1 removed package. But the status line says:

```
Eval / Summary Package: added 0, removed 0, changed 0, Rebuild: linux 0, darwin 0 
```

You are talking about the drift between May 12 and May 14. But if the tooling had references in the JSON file, the drift between April 10 and May 14 is actually relevant.
