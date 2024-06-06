From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pnpm.configHook` / `npmHooks.npm{Install,Build}Hook`: Support `pnpm-workspace.yaml` projects
Date: Thu, 06 Jun 2024 06:35:07 +0000
Message-ID: <316908.c2151512630@nixpkgs.nixlore.dev>
In-Reply-To: <316908@nixpkgs.nixlore.dev>
References: <316908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316908#issuecomment-2151512630
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For `bash-language-server`, I tried in the `buildPhase`:

```
pnpm --filter server run compile
pnpm run --filter server compile
```

And all of them gave me:

```
No projects matched the filters in "/build/source"
```

Which is peculiar... Running without a `--filter server` gave me the same errors as using `npmHooks.npmBuildHook` gave me...
