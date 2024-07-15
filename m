From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet: fetchDeps now requires project files, breaking azure-functions-core-tools
Date: Mon, 15 Jul 2024 22:12:42 +0000
Message-ID: <327489.c2229526070@nixpkgs.nixlore.dev>
In-Reply-To: <327489@nixpkgs.nixlore.dev>
References: <327489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327489#issuecomment-2229526070
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be `lib.escapeShellArgs` (plural).

https://github.com/NixOS/nixpkgs/blob/3d1c1c0fceff9c91ec88ca56d58d340bf0c91439/pkgs/build-support/dotnet/build-dotnet-module/default.nix#L230-L231

Introduced in #316362.

```
nix-repl> lib.escapeShellArg []
"''"
nix-repl> lib.escapeShellArgs []
""
```
