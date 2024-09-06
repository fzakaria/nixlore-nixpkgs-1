From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] dotnet: add override mechanism for nuget packages
Date: Fri, 06 Sep 2024 21:10:42 +0000
Message-ID: <339953.rc1747721196@nixpkgs.nixlore.dev>
In-Reply-To: <339953.rc1747134696@nixpkgs.nixlore.dev>
References: <339953@nixpkgs.nixlore.dev> <339953.rc1747134696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339953#discussion_r1747721196
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
> @@ -114,23 +111,35 @@ let
> [...]
> +      "runtimeId"
> +      "disabledTests"
> +      "testProjectFile"
> +      "buildType"
> +      "selfContainedBuild"
> +      "useDotnet"
> +      "useAppHost"
> +    ]

> On reflection I think this is the least surprising behaviour, even if it does feel a little messy internally; an end user (packager) would likely expect any argument they've passed to a builder function to be also made available in stdenv.

One problem with that is sometimes, like with nugetDeps, there are negative consequences to including it.

Stripping them definitely feels wrong though.  Like either it should be two separate attrset arguments, or one as an attribute in the other.
