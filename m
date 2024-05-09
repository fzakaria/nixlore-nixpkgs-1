From: "purepani" <purepani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Thu, 09 May 2024 23:51:53 +0000
Message-ID: <290715.c2103616609@nixpkgs.nixlore.dev>
In-Reply-To: <290715@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#issuecomment-2103616609
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm having trouble packaging https://github.com/bash-lsp/bash-language-server (that has [this `pnpm-lock.yaml`](https://github.com/bash-lsp/bash-language-server/blob/main/pnpm-lock.yaml) file). I'm getting:
> 
> ```
> @nix { "action": "setPhase", "phase": "unpackPhase" }
> Running phase: unpackPhase
> unpacking source archive /nix/store/4f0wfhml6zm3wq9150569riycdh4lc5r-source
> source root is source
> @nix { "action": "setPhase", "phase": "patchPhase" }
> Running phase: patchPhase
> @nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
> Running phase: updateAutotoolsGnuConfigScriptsPhase
> @nix { "action": "setPhase", "phase": "installPhase" }
> Running phase: installPhase
>  WARN  using --force I sure hope you know what you are doing
>  ERR_PNPM_LOCKFILE_CONFIG_MISMATCH  Cannot proceed with the frozen installation. The current "overrides" configuration doesn't match the value found in the lockfile
> 
> Update your lockfile using "pnpm install --no-frozen-lockfile"
> ```
> 
> Any idea what to do?

Which version of pnpm were you using?
It looks like this was a bug
https://github.com/pnpm/pnpm/issues/7184
