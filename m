From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: improve buildDotnetGlobalTool
Date: Tue, 03 Dec 2024 14:40:33 +0000
Message-ID: <361464.rc1867847607@nixpkgs.nixlore.dev>
In-Reply-To: <361464.rc1867809257@nixpkgs.nixlore.dev>
References: <361464@nixpkgs.nixlore.dev> <361464.rc1867809257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361464#discussion_r1867847607
X-GitHub-Login: corngood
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

Yeah, I don't love it either, but the idea was just to get automatic upgrades going for these packages.  If it starts doing stupid things we can always fix or disable it.

For example, we could strip pre-release versions in jq, then `| sort -V | tail -n1`.
