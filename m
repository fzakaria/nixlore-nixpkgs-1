From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnetCorePackages.dotnet_9.vmr: 9.0.0-preview.1 -> 9.0.0-preview.2
Date: Fri, 05 Apr 2024 18:03:11 +0000
Message-ID: <301546.c2040354089@nixpkgs.nixlore.dev>
In-Reply-To: <301546@nixpkgs.nixlore.dev>
References: <301546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301546#issuecomment-2040354089
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, another question, what does .NET 9 use node.js for? I saw it got added as a dep and got curious

Oh, funny story...  So in 8.0 they have some files in the repo like:

https://github.com/dotnet/dotnet/blob/v8.0.3/src/aspnetcore/src/Components/Web.JS/dist/Release/blazor.web.js

Which is some sort of minified, compiled artefact, built by node/npm.  I think it always _could_ be built, even in 8.0, if you had node available, but it would fall-back to the compiled one.  In 9.0.0-preview.2 they removed the compiled files.

In order for it to build self-contained, they added the whole binary cache of npm dependencies, into the repo (https://github.com/dotnet/source-build/issues/4161), which they install from during build.  This is not really open source, but it works for now.  Long term, we might have to pull in the node dependencies from nixpkgs and/or node2nix.
