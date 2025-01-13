From: "ezemtsov" <ezemtsov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Allow overriding duplicates in DLL dependencies at dotnet-sdk-setup-hook.sh
Date: Mon, 13 Jan 2025 21:44:28 +0000
Message-ID: <373492.c2588283437@nixpkgs.nixlore.dev>
In-Reply-To: <373492@nixpkgs.nixlore.dev>
References: <373492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373492#issuecomment-2588283437
X-GitHub-Login: ezemtsov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@corngood hi, and thanks for the quick response :)

I'm maintaining a big private nix-based monorepository with numerous .NET packages built by `buildDotnetModule`. The company is using a custom overlay for years, so currently I'm trying to migrate the existing build processes to the upstream version of the builder and start using the json locks, but there're few issues.

1. `fetch-deps` is a very funky, sometimes freezes or runs `dotnet restore` repeatedly over the same project. As well, it doesn't support private nuget feeds, which we strictly require, so I couldn't make a use for it.

2. `nuget-to-json` works just great, yet the results depend fully on the parameters of the (cs/fs) project and flags passed to the `dotnet restore` command. Some of the projects are failing to restore due to `error NU1101: Unable to find package runtime.any...` so I'm trying to make a use of `--use-current-runtime` and/or `<RuntimeIdentifier>` parameter.

3. One of the projects here is using two runtime identifiers, `win-x64` and `linux-x64`. Running .NET restore and nuget-to-json brings the list of runtime packages that go in conflict since some of the DLLs are added forcefully to the nuget feed from the SDK.

If changing the default behavior is not preferable, maybe we could consider allowing to ignore collisions or to omit the collision check as it was done in [buildEnv, Python and others](https://github.com/NixOS/nixpkgs/blob/18b6ca213a2cb5c174261c5208eea9ca80229e2c/pkgs/build-support/buildenv/default.nix#L31)?
