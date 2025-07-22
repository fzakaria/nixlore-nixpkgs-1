From: "ljxfstorm" <ljxfstorm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: 0.1.7 -> 0.1.9
Date: Tue, 22 Jul 2025 02:21:22 +0000
Message-ID: <421992.c3100501367@nixpkgs.nixlore.dev>
In-Reply-To: <421992@nixpkgs.nixlore.dev>
References: <421992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421992#issuecomment-3100501367
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Attached is the build log.
> 
> [jdlyr1n8z31s9m44iv5liqjiynzdsdp1-gemini-cli-0.1.14-pre.drv.txt](https://github.com/user-attachments/files/21347557/jdlyr1n8z31s9m44iv5liqjiynzdsdp1-gemini-cli-0.1.14-pre.drv.txt)

The `vscode-ide-companion` introduced upstream in 0.1.13 is causing the new build failure.
Specifically, it installs `@vscode/vsce` by calling `npx` within the `scripts/build.js`, but it doesn't include `@vscode/vsce` as a `devDependency` in `vscode-ide-companion`'s `package.json`.
Since the current Nix package only exports `gemini-cli`, the `vscode-ide-companion` is actually unnecessary for our setup. Therefore, a workaround, as provided by @lonerOrz, is to simply remove the `vscode-ide-companion` and `@vscode/vsce` installation.
However, this workaround is unlikely to be accepted upstream.
I haven't personally used the `vscode-ide-companion` yet. Perhaps the Nix package should export `vscode-ide-companion` as well to align with upstream changes. And we'll need a separate pull request upstream to address its `devDependencies` issue.
