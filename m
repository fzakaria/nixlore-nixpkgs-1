From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dotnet: february 2025 releases
Date: Mon, 17 Feb 2025 16:37:07 +0000
Message-ID: <381484.c2663609619@nixpkgs.nixlore.dev>
In-Reply-To: <381484@nixpkgs.nixlore.dev>
References: <381484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381484#issuecomment-2663609619
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Which doesn't find the correct host when the runtime and sdk are symlinked into DOTNET_ROOT.
>
> For `combineSdks` I may just change it to copy files instead of symlinking.  That'll also slightly reduce closure size in most cases.

Is the `combinePackages` really needed in this case though? Wouldn't it be enough that the programs already run on the source-built runtime through `.runtime` on the SDK?

We already have issues with the source-built variant not working with roslyn-ls, I'd rather not force people into using it more than necessary, they should be able to choose between them until we can ensure that one is a drop-in replacement of the other.
