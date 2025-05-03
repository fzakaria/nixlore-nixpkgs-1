From: "donottellmetonottellyou" <donottellmetonottellyou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-extensions.ms-dotnettools.csharp: debugging does not start in vscode for dotnet console application
Date: Sat, 03 May 2025 23:11:27 +0000
Message-ID: <398984.c2848851626@nixpkgs.nixlore.dev>
In-Reply-To: <398984@nixpkgs.nixlore.dev>
References: <398984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398984#issuecomment-2848851626
X-GitHub-Login: donottellmetonottellyou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> because it is a self-contained binary. The same solution will need to be applied here.

@GGG-KILLER 
Wouldn't this be linking to the runtime, because it's a language server interface?

According to the [nixpkgs reference](https://nixos.org/manual/nixpkgs/unstable/#dotnet):
> useDotnetFromEnv will change the binary wrapper so that it uses the .NET from the environment. The runtime specified by dotnet-runtime is given as a fallback in case no .NET is installed in the user’s environment. This is most useful for .NET global tools and LSP servers, which often extend the .NET CLI and their runtime should match the users’ .NET runtime.

So whether or not dotnet is used for the extension itself, it *should* still also have a runtime dependency on the system/environment dotnet sdk, since that is where the LSP is?

I would think that is also where the reproducibility issues are coming from. If an application is tested with a certain sdk/runtime x, but the user uses runtime y, and sdk x and runtime y disagree on where to find ICU, or ICU is incompatible, then even though it passed the build test, it could still fail on launch.

I'm sorry if I'm not understanding correctly or something
