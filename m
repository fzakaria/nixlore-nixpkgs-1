From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/{pr,push}: init
Date: Sun, 08 Jun 2025 12:38:18 +0000
Message-ID: <415006.rc2134678804@nixpkgs.nixlore.dev>
In-Reply-To: <415006.patch.c08b86e962a6@nixpkgs.nixlore.dev>
References: <415006@nixpkgs.nixlore.dev> <415006.patch.c08b86e962a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415006#discussion_r2134678804
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -9,6 +9,30 @@ on:
>  permissions: {}
>  
>  jobs:
> +  other:

This job was called "Eval aliases" before, but that doesn't fit, because we eval aliases **and** we run `nix flake check` in this job. I have a really hard time coming up with a good name for this job. Right now it's "PR / Eval / other", but that looks confusing next to "PR / Eval / x86_64-linux" & Co... as if we were eval'ing other systems here.
