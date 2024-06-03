From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Mon, 03 Jun 2024 08:44:36 +0000
Message-ID: <290715.c2144630243@nixpkgs.nixlore.dev>
In-Reply-To: <290715@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#issuecomment-2144630243
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, we need to change how this works for monorepos/workspaces.

Normal projects:
- package.json, pnpm-lock.yaml and node_modules are in the same directory

Changing `sourceRoot` of `fetchDeps` is sufficient, in case the pnpm project isn't in the root of `src`.

Workspace projects:
- pnpm-lock.yaml and node_modules are in workspace root
- package.json is in a subdirectory

Changing `sourceRoot` to a subdirectory leads to a read only project root and therefore stops pnpm from creating a `node_modules` directory.
I tried changing the `node_modules` path using `--modules-dir` but it seemed like it didn't do anything?
