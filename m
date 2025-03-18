From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.sdk_8_0-bin: 8.0.406 -> 8.0.407
Date: Tue, 18 Mar 2025 18:24:50 +0000
Message-ID: <390611.c2734324928@nixpkgs.nixlore.dev>
In-Reply-To: <390611@nixpkgs.nixlore.dev>
References: <390611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390611#issuecomment-2734324928
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I don't understand the 'rebuild report', but this is clearly broken:

```
$ nix build github:r-ryantm/nixpkgs/daf7becc9109f6dc61854e9da4c17302b1ece61f#dotnet-sdk
error:
       … while evaluating the attribute 'sdk_8_0'
         at /nix/store/idh59v1njca0fh0sh027d6mrc93xlp46-source/pkgs/development/compilers/dotnet/default.nix:169:3:
          168|   sdk_9_0_2xx = combineSdk sdk_9_0_1xx pkgs.sdk_9_0_2xx-bin;
          169|   sdk_8_0 = sdk_8_0_4xx;
             |   ^
          170|   sdk_9_0 = sdk_9_0_2xx;

       … while calling the 'throw' builtin
         at /nix/store/idh59v1njca0fh0sh027d6mrc93xlp46-source/pkgs/development/compilers/dotnet/default.nix:100:7:
           99|     if (overlay.runtime.version != base.runtime.version) then
          100|       throw "combineSdk: unable to combine ${overlay.name} with ${base.name} because runtime versions don't match (${overlay.runtime.version} != ${base.runtime.version})"
             |       ^
          101|     else

       error: combineSdk: unable to combine dotnet-sdk-wrapped-8.0.407 with dotnet-sdk-wrapped-8.0.113 because runtime versions don't match (8.0.14 != 8.0.13)
```

It needs to be combined with the VMR updates, which I'm doing in #389338.
