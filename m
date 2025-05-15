From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Thu, 15 May 2025 15:30:40 +0000
Message-ID: <406825.rc2091463486@nixpkgs.nixlore.dev>
In-Reply-To: <406825.rc2090371630@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev> <406825.rc2090371630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2091463486
X-GitHub-Login: winterqt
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

You’re right that this could be done with plaintext files just fine, but then we’d lose being able to encode/uphold that we want two eval results from the same Nixpkgs checkout (just with different path names) — of course, there would never be a mismatch, but it’s a useful property to have especially when running locally.

Sorry, this is… hard to explain for sure.
