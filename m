From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: strip signature files from NuGet
Date: Sat, 13 Jul 2024 18:27:19 +0000
Message-ID: <326785.rc1676876125@nixpkgs.nixlore.dev>
In-Reply-To: <326785@nixpkgs.nixlore.dev>
References: <326785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326785#discussion_r1676876125
X-GitHub-Login: corngood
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

I don't really know anything about the zip format, but I'm a little surprised this works reliably.

So presumably the nuget server simply adds a file to the zip you upload, without ever recompressing it or anything?  I wonder if that's somehow guaranteed?

If that's the case I guess this should be a lot faster than repacking it.
