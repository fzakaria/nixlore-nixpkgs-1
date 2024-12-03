From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: improve buildDotnetGlobalTool
Date: Tue, 03 Dec 2024 14:31:48 +0000
Message-ID: <361464.rc1867830917@nixpkgs.nixlore.dev>
In-Reply-To: <361464.rc1867809257@nixpkgs.nixlore.dev>
References: <361464@nixpkgs.nixlore.dev> <361464.rc1867809257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361464#discussion_r1867830917
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-global-tool/update.sh b/pkgs/build-support/dotnet/build-dotnet-global-tool/update.sh
> @@ -0,0 +1,26 @@
> [...]
> +    nix --extra-experimental-features nix-command eval --json --impure -f . "$1" | jq -r .
> +}
> +
> +nugetName=$(nixeval "$attr.nupkg.pname")
> +
> +# always skip prerelease versions for now
> +version=$(curl -fsSL "https://api.nuget.org/v3-flatcontainer/$nugetName/index.json" |
> +    jq -er '.versions | last(.[] | select(match("^[0-9]+\\.[0-9]+\\.[0-9]+$")))')

Fair, a bit uneasy we're depending on undocumented behavior but I don't think there's an easy way to do it without using another language.
