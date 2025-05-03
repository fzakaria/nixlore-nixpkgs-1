From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-extensions.ms-dotnettools.csharp: debugging does not start in vscode for dotnet console application
Date: Sat, 03 May 2025 23:16:16 +0000
Message-ID: <398984.c2848853233@nixpkgs.nixlore.dev>
In-Reply-To: <398984@nixpkgs.nixlore.dev>
References: <398984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398984#issuecomment-2848853233
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wouldn't this be linking to the runtime, because it's a language server interface?
>
> According to the [nixpkgs reference](https://nixos.org/manual/nixpkgs/unstable/#dotnet):
> > [...]
> 
> So whether or not dotnet is used for the extension itself, it *should* still also have a runtime dependency on the system/environment dotnet sdk, since that is where the LSP is?
> 
> I would think that is also where the reproducibility issues are coming from. If an application is tested with a certain sdk/runtime x, but the user uses runtime y, and sdk x and runtime y disagree on where to find ICU, or ICU is incompatible, then even though it passed the build test, it could still fail on launch.

No, because in the VSCode C# extension, we don't build anything from source, we just patch the existing binaries to run in nix.
So nothing is built, the binary that already exists in the extension is used and it is built as a self-contained binary.

If the .NET from the SDK is broken, it should generate a warning, but not cause the binaries themselves to not run at all.
