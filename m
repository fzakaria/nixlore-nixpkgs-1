From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nuget-to-nix: Generated file not formatted
Date: Wed, 04 Dec 2024 20:07:31 +0000
Message-ID: <358025.c2518457960@nixpkgs.nixlore.dev>
In-Reply-To: <358025@nixpkgs.nixlore.dev>
References: <358025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358025#issuecomment-2518457960
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One possible approach would be to detect if a `deps.nix` file exists as a sibling to `$1` when doing the [final installation](https://github.com/NixOS/nixpkgs/blob/8254cef69de8ae2860ebbf19795a34439d213016/pkgs/build-support/dotnet/add-nuget-deps/fetch-deps.sh#L10) of the generated json lockfile...

With something like `[ -f "$(dirname "$1")/deps.nix" ]` we could a) convert json -> nix (using jq?) and b) print a deprecation warning.

This would only cover updating, rather than attempting to create the _initial_ lockfile having declared `nugetDeps = ./deps.nix` in buildDotnetModule, however the docs recommend that the initial generation be done without `fetch-deps` anyway and I think it's fine for _new_ code to have less support for deprecated stuff anyway.
