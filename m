From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval/compare: manage the "by: package-maintainer" label
Date: Sat, 17 May 2025 20:58:25 +0000
Message-ID: <407465.c2888581073@nixpkgs.nixlore.dev>
In-Reply-To: <407465@nixpkgs.nixlore.dev>
References: <407465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407465#issuecomment-2888581073
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, this fails eval now:

```
       error: expected a string but found an integer: 9132420
       at /home/runner/work/nixpkgs/nixpkgs/target/ci/eval/compare/default.nix:122:29:
          121|           ++ lib.optional (
          122|             maintainers ? ${githubAuthorId}
             |                             ^
          123|             && lib.all (lib.flip lib.elem maintainers.${githubAuthorId}) (
```
