From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pnpm.configHook` / `npmHooks.npm{Install,Build}Hook`: Support `pnpm-workspace.yaml` projects
Date: Fri, 07 Jun 2024 08:02:49 +0000
Message-ID: <316908.c2154307888@nixpkgs.nixlore.dev>
In-Reply-To: <316908@nixpkgs.nixlore.dev>
References: <316908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316908#issuecomment-2154307888
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow Thanks @nathanscully ! The main insight you bring, is that the argument `--filter` gets, is not the name of the directory of the subproject, but the `name` (defined in the folder's `package.json`) - which wasn't clear for me when reading pnpm's docs (https://pnpm.io/filtering ). The PR for `bash-language-server` is ready now at https://github.com/NixOS/nixpkgs/pull/317954 .

I conclude that we need a `pnpm.installHook` that will take care of such details (related to https://github.com/NixOS/nixpkgs/issues/317927 ).
