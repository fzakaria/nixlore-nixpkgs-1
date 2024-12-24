From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dnspy: init at 6.5.1
Date: Tue, 24 Dec 2024 01:28:42 +0000
Message-ID: <348390.rc1896265606@nixpkgs.nixlore.dev>
In-Reply-To: <348390.rc1896198340@nixpkgs.nixlore.dev>
References: <348390@nixpkgs.nixlore.dev> <348390.rc1896198340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348390#discussion_r1896265606
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/update.sh b/pkgs/development/compilers/dotnet/update.sh
> @@ -265,11 +284,12 @@ update() {
> [...]
> 
> -    local release_content aspnetcore_version runtime_version
> +    local release_content aspnetcore_version windowsdesktop_version runtime_version
>      local -a sdk_versions
> 
>      release_content=$(release "$content" "$major_minor_patch")
>      aspnetcore_version=$(jq -r '."aspnetcore-runtime".version' <<< "$release_content")
> +    windowsdesktop_version=$(jq -r '."windowsdesktop".version' <<< "$release_content")

I don't think a .NET release can be changed after it was published? So as long as we are checking the release verson, we should be fine.
But looks like actually we aren't. The update script compares `$major_minor_patch` (which comes from `release-version`/`latest-release`) to `runtime_${major_minor_underscore}.version`, and technically the release version can differ from the runtime version.
