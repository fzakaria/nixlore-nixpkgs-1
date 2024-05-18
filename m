From: "nathanscully" <nathanscully@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Sat, 18 May 2024 12:04:17 +0000
Message-ID: <290715.c2118801278@nixpkgs.nixlore.dev>
In-Reply-To: <290715@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#issuecomment-2118801278
X-GitHub-Login: nathanscully
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for working on this. I've been wanting to package pnpm projects for a while and this makes it much easier. I tested it out on a nextjs app here https://github.com/nathanscully/next-pnpm-nix and had no issues. I did have issues with it in a monorepo using `pnpm deploy`: https://github.com/nathanscully/pnpm-monorepo-test/tree/pnpm-nixpkgs for one of the packages, but the others which included workspace dependencies were ok.

I'm getting the following error for the nextjs app in the mono repo which looks very similar to https://github.com/NixOS/nixpkgs/pull/309100
```
       la/private/tmp/nix-build-frontend.drv-0/8b9z6rsmjic7cdchzkmiqdsksmq5l69d-source/apps/frontend:
       >  ERR_PNPM_NO_OFFLINE_META  Failed to resolve string-width@>=4.2.0 <5.0.0-0 in package mirror /private/tmp/nix-build-frontend.drv-0/tmp.fiUSfrvX7c/Library/Caches/pnpm/metadata/registry.npmjs.org/string-width.json
       >
       > This error happened while installing the dependencies of tailwindcss@3.4.3
       >  at sucrase@3.35.0
       >  at glob@10.3.10
       >  at jackspeak@2.3.6
       >  at @isaacs/cliui@8.0.2
       > Progress: resolved 13, reused 14, downloaded 0, added 0
       > /nix/store/g224xn9nwzf16jr94f1jx4jsnlazkl2a-stdenv-darwin/setup: line 140: pop_var_context: head of shell_variables not a function context
```
So I am guessing this is a pnpm specific issue related, just flagging it incase anyone else has any ideas to resolve it.
