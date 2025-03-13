From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roslyn-ls: 4.14.0-1.25074.7 -> 4.14.0-2.25120.5
Date: Thu, 13 Mar 2025 08:47:03 +0000
Message-ID: <388037.c2720429299@nixpkgs.nixlore.dev>
In-Reply-To: <388037@nixpkgs.nixlore.dev>
References: <388037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388037#issuecomment-2720429299
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> then it builds. these deps were removed due an error in the dotnet tooling
> 
> This was fixed in #388841

Hmm I wanted to run the update script from the start, on current master. It should work, right?
Somehow when I run `nix build .#roslyn-ls.fetch-deps` and then try to run the generated script as always, it stops at configurePhase and never generates the deps.json file.

```
  Restored /tmp/fetch-deps-roslyn-ls-4.14.0-2.25120.5.bDTrpr/source/src/LanguageServer/Protocol/Microsoft.CodeAnalysis.LanguageServer.Protocol.csproj (in 140 ms).
  Restored /tmp/fetch-deps-roslyn-ls-4.14.0-2.25120.5.bDTrpr/source/src/Workspaces/MSBuild/Core/Microsoft.CodeAnalysis.Workspaces.MSBuild.csproj (in 331 ms).
  Restored /tmp/fetch-deps-roslyn-ls-4.14.0-2.25120.5.bDTrpr/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj (in 207 ms).
Finished dotnetConfigureHook
configurePhase completed in 2 minutes 29 seconds
```
Then it exists with non-zero exit code without any error.

Do you know if it's some kind of known issue?
