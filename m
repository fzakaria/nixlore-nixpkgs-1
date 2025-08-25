From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: .NET 6/7 are EOL
Date: Mon, 25 Aug 2025 20:27:31 +0000
Message-ID: <326335.c3221640447@nixpkgs.nixlore.dev>
In-Reply-To: <326335@nixpkgs.nixlore.dev>
References: <326335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326335#issuecomment-3221640447
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`msbuild` actually does build if you just switch it to SDK 8.  I don't think it actually uses the SDK for anything important.  It seems to just do horrific stuff like:

```
    ln -s $(find ${dotnet-sdk.unwrapped}/share/dotnet -name libhostfxr${sharedLibrary}) artifacts/mono-msbuild/SdkResolvers/Microsoft.DotNet.MSBuildSdkResolver/
```

In fact, it doesn't even need `dotnet-sdk` in `nativeBuildInputs`.  It only has it there so `dotnet-sdk-setup-hook.sh` will run and configure nuget stuff.
