From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `dotnet run` does not work without FHS with SDK 9 and net8.0 target
Date: Sun, 22 Dec 2024 18:19:33 +0000
Message-ID: <367026.c2558545712@nixpkgs.nixlore.dev>
In-Reply-To: <367026@nixpkgs.nixlore.dev>
References: <367026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367026#issuecomment-2558545712
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cc: @NixOS/dotnet

This happens because it's using an unpatched `$HOME/.nuget/packages/microsoft.netcore.app.host.linux-x64/8.0.11/runtimes/linux-x64/native/apphost`.  It wouldn't be a problem when building a package in stdenv, because nuget packages are patched automatically there.

As a workaround for `nix shell`, you can probably do this:
```
export NUGET_FALLBACK_PACKAGES=$(nix build --impure --print-out-paths --no-link --expr 'with import <nixpkgs> {}; symlinkJoin { name = "pkgs"; paths = dotnetCorePackages.sdk_8_0.packages; }')/share/nuget/packages/
```
In `nix develop`, running `configureNuget` in the root of a dotnet project should do something similar.

In both cases you'll end up with $NUGET_FALLBACK_PACKAGES pointing to properly patched packages.

Long term I can think of a couple of options:
- modify the SDK to patch any nuget packages after installation
- modify the SDK to find 'installed' packages automatically
