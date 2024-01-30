From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: drop unzip
Date: Tue, 30 Jan 2024 10:25:14 +0000
Message-ID: <279934.c1916531889@nixpkgs.nixlore.dev>
In-Reply-To: <279934@nixpkgs.nixlore.dev>
References: <279934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279934#issuecomment-1916531889
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since, this commit, the invidious update script is broken.
More precisely, `nix-prefetch -I nixpkgs=. 'invidious'` fails with
```
error:
       … while evaluating attribute 'bash_vars'

         at «none»:0: (source not available)

       … while evaluating attribute 'drv_path'

         at «none»:0: (source not available)

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: attribute 'override' missing

       at /scratch/alya/galepage/nixpkgs/pkgs/build-support/fetchgithub/default.nix:31:47:

           30|   # is more stable in that case.
           31|   fetcher = if useFetchGit then fetchgit else fetchzip.override { withUnzip = false; };
             |                                               ^
           32|   privateAttrs = lib.optionalAttrs private {
```
