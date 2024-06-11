From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roslyn-ls: 4.10.0-2.24124.2 -> 4.12.0-1.24359.11
Date: Tue, 11 Jun 2024 13:42:30 +0000
Message-ID: <318497.c2160802310@nixpkgs.nixlore.dev>
In-Reply-To: <318497@nixpkgs.nixlore.dev>
References: <318497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318497#issuecomment-2160802310
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

eh, current status: linux - works, darwin - build error, reproducible locally with plain `dotnet build`

Looks like upstream issue: https://github.com/dotnet/roslyn/issues/73439

A part of our log:
```
  Microsoft.CodeAnalysis.CSharp net8.0 failed with 14333 error(s) (17.5s)
    /private/tmp/nix-build-roslyn-ls-4.11.0-3.24307.2.drv-0/tmp.DDpdZBNUmZ/.nuget/packages/microsoft.net.compilers.toolset/4.11.0-2.24270.4/tasks/netcore/Microsoft.CSharp.Core.targets(85,5): error : Process terminated. System.InsufficientExecutionStackException: Insufficient stack to continue executing the program safely. This can happen from having too many functions on the call stack or function on the stack using too much stack space.
    /private/tmp/nix-build-roslyn-ls-4.11.0-3.24307.2.drv-0/tmp.DDpdZBNUmZ/.nuget/packages/microsoft.net.compilers.toolset/4.11.0-2.24270.4/tasks/netcore/Microsoft.CSharp.Core.targets(85,5): error :    at System.Runtime.CompilerServices.RuntimeHelpers.EnsureSufficientExecutionStack()
    /private/tmp/nix-build-roslyn-ls-4.11.0-3.24307.2.drv-0/tmp.DDpdZBNUmZ/.nuget/packages/microsoft.net.compilers.toolset/4.11.0-2.24270.4/tasks/netcore/Microsoft.CSharp.Core.targets(85,5): error :    at Microsoft.CodeAnalysis.StackGuard.EnsureSufficientExecutionStack(Int32 recursionDepth)
    /private/tmp/nix-build-roslyn-ls-4.11.0-3.24307.2.drv-0/tmp.DDpdZBNUmZ/.nuget/packages/microsoft.net.compilers.toolset/4.11.0-2.24270.4/tasks/netcore/Microsoft.CSharp.Core.targets(85,5): error :    at Microsoft.CodeAnalysis.CSharp.CSharpSyntaxWalker.Visit(SyntaxNode node)
```
