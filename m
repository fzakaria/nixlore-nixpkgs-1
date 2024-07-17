From: "ryanseipp" <ryanseipp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildDotnetModule seems to break when specifying the projectFile and setting packNupkg=true?
Date: Wed, 17 Jul 2024 23:33:08 +0000
Message-ID: <283430.c2234720170@nixpkgs.nixlore.dev>
In-Reply-To: <283430@nixpkgs.nixlore.dev>
References: <283430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283430#issuecomment-2234720170
X-GitHub-Login: ryanseipp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`dotnet pack` does not take a `--runtime` argument as it's meant to publish a NuGet package usable on any supported architecture. As I see it, the options are to remove the `--no-build` flag, and let dotnet rebuild within the pack command, or re-run `dotnet build` without the `runtimeIdFlagsArray` arguments.
