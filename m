From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] naps2: 7.3.0 -> 7.4.0
Date: Sun, 07 Apr 2024 08:04:00 +0000
Message-ID: <302058.c2041359152@nixpkgs.nixlore.dev>
In-Reply-To: <302058@nixpkgs.nixlore.dev>
References: <302058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302058#issuecomment-2041359152
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar , indeed it seems to fail. It's caused by a dependency issue that I cannot seem to fix because I don't have a proper aarch64 device yet and cross-compiling does not work for me.

```
/build/tmp.32zhrRzUgj/.nuget/packages/grpc.tools/2.59.0/build/_protobuf/Google.Protobuf.Tools.targets(291,5): error MSB6006: "/build/tmp.32zhrRzUgj/.nuget/packages/grpc.tools/2.59.0/tools/linux_arm64/protoc" exited with code 139. [/build/source/NAPS2.Sdk/NAPS2.Sdk.csproj::TargetFramework=net6]
/nix/store/0clqpvcz25np1bx1jigya7ywapni9pxp-dotnet-sdk-8.0.203/sdk/8.0.203/Microsoft.Common.CurrentVersion.targets(2110,5): error MSB4181: The "MSBuild" task returned false but did not log an error. [/build/source/NAPS2.Lib/NAPS2.Lib.csproj::TargetFramework=net8]
Build FAILED.
```

I've marked it as broken for the mean time.
