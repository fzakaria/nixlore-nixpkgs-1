From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: improve language coverage of passthru.tests for dotnet sdks
Date: Sat, 04 Jan 2025 17:11:10 +0000
Message-ID: <370789.r2530768740@nixpkgs.nixlore.dev>
In-Reply-To: <370789@nixpkgs.nixlore.dev>
References: <370789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370789#pullrequestreview-2530768740
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tests pass on all SDKs and runtimes except F# on .NET 6, however, since we'll be dropping it soon I don't think it's worth worrying about it.

Tested using
```console
$ NIXPKGS_ALLOW_INSECURE=1 nix-build --no-out-link \
    --keep-going \
    --no-build-output \
    -A dotnetCorePackages.aspnetcore_6_0.passthru.tests \
    -A dotnetCorePackages.runtime_6_0.passthru.tests \
    -A dotnetCorePackages.sdk_6_0_4xx.passthru.tests \
    -A dotnetCorePackages.sdk_6_0_1xx.passthru.tests \
    -A dotnetCorePackages.aspnetcore_7_0.passthru.tests \
    -A dotnetCorePackages.runtime_7_0.passthru.tests \
    -A dotnetCorePackages.sdk_7_0_4xx.passthru.tests \
    -A dotnetCorePackages.sdk_7_0_3xx.passthru.tests \
    -A dotnetCorePackages.sdk_7_0_1xx.passthru.tests \
    -A dotnetCorePackages.aspnetcore_8_0.passthru.tests \
    -A dotnetCorePackages.runtime_8_0.passthru.tests \
    -A dotnetCorePackages.sdk_8_0_4xx.passthru.tests \
    -A dotnetCorePackages.sdk_8_0_3xx.passthru.tests \
    -A dotnetCorePackages.sdk_8_0_1xx.passthru.tests \
    -A dotnetCorePackages.aspnetcore_9_0.passthru.tests \
    -A dotnetCorePackages.runtime_9_0.passthru.tests \
    -A dotnetCorePackages.sdk_9_0_1xx.passthru.tests \
    -A dotnetCorePackages.dotnet_8.aspnetcore.passthru.tests \
    -A dotnetCorePackages.dotnet_8.runtime.passthru.tests \
    -A dotnetCorePackages.dotnet_8.sdk.passthru.tests \
    -A dotnetCorePackages.dotnet_9.aspnetcore.passthru.tests \
    -A dotnetCorePackages.dotnet_9.runtime.passthru.tests \
    -A dotnetCorePackages.dotnet_9.sdk.passthru.tests
```

Reviewed-by: GGG-KILLER <GGG-KILLER@users.noreply.github.com>
