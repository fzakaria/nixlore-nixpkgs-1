From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dotnet: use unpacked packages in store
Date: Tue, 16 Jul 2024 19:51:13 +0000
Message-ID: <327651.rc1679991377@nixpkgs.nixlore.dev>
In-Reply-To: <327651.rc1679953565@nixpkgs.nixlore.dev>
References: <327651@nixpkgs.nixlore.dev> <327651.rc1679953565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327651#discussion_r1679991377
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-check-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-check-hook.sh
> @@ -42,24 +42,26 @@ dotnetCheckHook() {
> [...]
> -    local projectFile
> +    local projectFile runtimeId
>      for projectFile in "${dotnetTestProjectFilesArray[@]-${dotnetProjectFilesArray[@]}}"; do
> -        local runtimeIdFlagsArray=()
> -        if [[ $projectFile == *.csproj ]]; then
> -            runtimeIdFlagsArray=("--runtime" "$dotnetRuntimeId")
> -        fi
> +        for runtimeId in "${dotnetRuntimeIdsArray[@]}"; do

it was for completeness, but in theory you could run multiple cpu archs on the same OS
