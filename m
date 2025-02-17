From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dotnet: february 2025 releases
Date: Mon, 17 Feb 2025 15:51:37 +0000
Message-ID: <381484.c2663500270@nixpkgs.nixlore.dev>
In-Reply-To: <381484@nixpkgs.nixlore.dev>
References: <381484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381484#issuecomment-2663500270
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Marked draft due to the `tests.writers.simple.fsharpNoNugetDeps` failure, which shows a problem with `combinePackages`.

F# does this:
```
            // Probe for netsdk install, dotnet. and dotnet.exe is a constant offset from the location of System.Int32
            let candidate =
                let assemblyLocation =
                    Path.GetDirectoryName(typeof<Int32>.GetTypeInfo().Assembly.Location)

                Path.GetFullPath(Path.Combine(assemblyLocation, "..", "..", "..", dotnet))
```
Which doesn't find the correct host when the runtime and sdk are symlinked into DOTNET_ROOT.

For `combineSdks` I may just change it to copy files instead of symlinking.  That'll also slightly reduce closure size in most cases.
