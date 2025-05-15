From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Thu, 15 May 2025 15:21:29 +0000
Message-ID: <406825.rc2091443267@nixpkgs.nixlore.dev>
In-Reply-To: <406825.rc2090371630@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev> <406825.rc2090371630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2091443267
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

I only understand half of what you're saying, but I think this is all explanation for why importing those store paths into the nix store is hard. OK. But I don't get why we would even do that?

Just two json files with all store paths listed. If both systems evaluate to the same store paths, all good. If they differ, the way of evaluation changed the results. We just need plain text store paths to compare against each other, no?

At least that's how I understand the rebuild calculation is working - if the storepath to an attrpath is different, then it's a rebuild. If not - it's unchanged. And this works with plain JSON. Across different machines.

The same should apply for the release checks.
