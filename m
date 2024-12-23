From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: godot_4-mono : dotnet-sdk_6 is EOL (marked insecure)
Date: Mon, 23 Dec 2024 01:24:14 +0000
Message-ID: <365975.c2558725078@nixpkgs.nixlore.dev>
In-Reply-To: <365975@nixpkgs.nixlore.dev>
References: <365975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365975#issuecomment-2558725078
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> It won't be if you remove `dotnet-sdk_6.packages` from the build inputs.  In that case `fetch-deps` will add them.

Oh, I thought in that case it'd just simply refuse to compile since it doesn't have the targeting packs for 6.0 installed.
If there's an explicit `PackageReference` to it then it might work, but if it's just a TFM then it might fail I think, can't get on my PC right now so I'm not sure.

> In the past we've discussed breaking down `dotnet-sdk.packages` into either individual packages, or logically based on what's used for certain operations (targeting, publishing, AOT, etc).  This is a good example of something where pulling in all the packages is overkill.

Maybe we could start out by separating them in "packs" and then packages can choose which packs they want to use? Like ref pack for reference assemblies, aot pack for aot and R2R, runtime pack for the runtime libraries (System.IO, System.Text.Json, etc.) and so on, and then have a function on the SDK/runtime package where you can select them or on `buildDotnetModule`?
