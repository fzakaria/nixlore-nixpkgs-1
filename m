From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] dotnet: add override mechanism for nuget packages
Date: Fri, 06 Sep 2024 14:35:50 +0000
Message-ID: <339953.rc1747228705@nixpkgs.nixlore.dev>
In-Reply-To: <339953.patch.e6c700ed11f9@nixpkgs.nixlore.dev>
References: <339953@nixpkgs.nixlore.dev> <339953.patch.e6c700ed11f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339953#discussion_r1747228705
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix b/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix
> @@ -0,0 +1,49 @@
> [...]
> +        nativeBuildInputs = old.nativeBuildInputs or [ ] ++ [ autoPatchelfHook ];
> +
> +        buildInputs = old.buildInputs or [ ] ++ [ fontconfig ];
> +
> +        preInstall =
> +          old.preInstall or ""
> +          + ''
> +            rm -r runtimes/linux-{arm,arm64,musl-x64}

This needs to pick the right libs based on RID, and should be tested on arm.
