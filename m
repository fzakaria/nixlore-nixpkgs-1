From: "acuteaura" <acuteaura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitversion: build is defective
Date: Fri, 22 Aug 2025 08:35:36 +0000
Message-ID: <425327.c3213556005@nixpkgs.nixlore.dev>
In-Reply-To: <425327@nixpkgs.nixlore.dev>
References: <425327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425327#issuecomment-3213556005
X-GitHub-Login: acuteaura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/dotnet could you please have a look, I can't figure out why the build fails specifically with Nix. I've tried setting a specific SDK/Runtime version, but no dice.

```
{
  lib,
  buildDotnetGlobalTool,
  dotnetCorePackages,
}:

buildDotnetGlobalTool rec {
  pname = "dotnet-gitversion";
  nugetName = "GitVersion.Tool";
  version = "6.4.0";

  nugetHash = "sha256-0mVKDxvencguu/s8BFRSdmULJQITEbb6cf3ZzvRnw5o=";
  dotnet-sdk = dotnetCorePackages.sdk_9_0;
  dotnet-runtime = dotnetCorePackages.runtime_9_0;

  meta = {
    description = "From git log to SemVer in no time";
    homepage = "https://gitversion.net/";
    changelog = "https://github.com/GitTools/GitVersion/releases/tag/${version}";
    downloadPage = "https://github.com/GitTools/GitVersion";
    license = lib.licenses.mit;
    platforms = lib.platforms.linux ++ lib.platforms.windows ++ lib.platforms.darwin;
    maintainers = with lib.maintainers; [ acesyde ];
  };
}
```
