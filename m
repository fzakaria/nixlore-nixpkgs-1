From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openra depends on insecure dotnet-runtime-wrapped-6.0.36
Date: Mon, 02 Dec 2024 22:18:26 +0000
Message-ID: <360335.c2513069288@nixpkgs.nixlore.dev>
In-Reply-To: <360335@nixpkgs.nixlore.dev>
References: <360335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360335#issuecomment-2513069288
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

.NET 8 support is being worked on upstream: https://github.com/OpenRA/OpenRA/pull/21577

Until then you probably want to follow the instructions from the build log and allow the insecure dotnet-6 package:
```nix
nixpkgs.config.permittedInsecurePackages = [
    "aspnetcore-runtime-6.0.36"
    "aspnetcore-runtime-wrapped-6.0.36"
    "dotnet-sdk-6.0.428"
    "dotnet-sdk-wrapped-6.0.428"
  ];
```
