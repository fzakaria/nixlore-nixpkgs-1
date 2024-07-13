From: "Smaug123" <Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: strip signature files from NuGet
Date: Sat, 13 Jul 2024 19:00:37 +0000
Message-ID: <326785.rc1676882444@nixpkgs.nixlore.dev>
In-Reply-To: <326785.rc1676876125@nixpkgs.nixlore.dev>
References: <326785@nixpkgs.nixlore.dev> <326785.rc1676876125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326785#discussion_r1676882444
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/make-nuget-deps/make-source-independent.sh b/pkgs/build-support/dotnet/make-nuget-deps/make-source-independent.sh
> @@ -0,0 +1,20 @@
> [...]
> +    DOTNET_NOLOGO=1 DOTNET_CLI_TELEMETRY_OPTOUT=1 "$DOTNET_EXE" nuget verify "${ORIGINAL_NUPKG:?}"
> +    rm "$DOTNET_CLI_HOME"
> +    unset DOTNET_CLI_HOME
> +fi
> +
> +tmp_output=$(mktemp tmp-XXXXXXXX.zip)
> +cp "${ORIGINAL_NUPKG:?}" "$tmp_output"
> +zip -d "$tmp_output" ".signature.p7s"

I'm really struggling to find where this happens. NuGetGallery itself is net472, even, so my non-Windows IDE is crippled, but the only usage of [`SigningSpecifications`](https://github.com/NuGet/NuGet.Client/blob/128a5066b1438627ac69a2ffe9de564b2c09ee4d/src/NuGet.Core/NuGet.Packaging/Signing/Specifications/SigningSpecificationsV1.cs#L12) in NuGetGallery appears to be in test code. I'll keep digging and I'll ask the NuGet team.
