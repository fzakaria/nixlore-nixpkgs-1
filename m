From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `buildDotnetModule`: add support for installing pre-release tools
Date: Sun, 19 Jan 2025 23:29:20 +0000
Message-ID: <374663.rc1921657751@nixpkgs.nixlore.dev>
In-Reply-To: <374663.rc1921657662@nixpkgs.nixlore.dev>
References: <374663@nixpkgs.nixlore.dev> <374663.rc1921657662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374663#discussion_r1921657751
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-global-tool/update.sh b/pkgs/build-support/dotnet/build-dotnet-global-tool/update.sh
> @@ -12,9 +12,9 @@ nixeval() {
>  
>  nugetName=$(nixeval "$attr.nupkg.pname")
>  
> -# always skip prerelease versions for now
> +# allow prerelease versions
>  version=$(curl -fsSL "https://api.nuget.org/v3-flatcontainer/$nugetName/index.json" |
> -    jq -er '.versions | last(.[] | select(match("^[0-9]+\\.[0-9]+\\.[0-9]+$")))')
> +    jq -er '.versions | last(.[] | select(match("^[0-9]+\\.[0-9]+\\.[0-9]+(-[0-9A-Za-z.-]+)?(\\+[0-9A-Za-z.-]+)?$")))')

I think my suggestion would be to just leave this out for now.
