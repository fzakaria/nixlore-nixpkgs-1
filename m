From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dnspy: init at 6.5.1
Date: Tue, 24 Dec 2024 01:37:44 +0000
Message-ID: <348390.rc1896270665@nixpkgs.nixlore.dev>
In-Reply-To: <348390.rc1896198340@nixpkgs.nixlore.dev>
References: <348390@nixpkgs.nixlore.dev> <348390.rc1896198340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348390#discussion_r1896270665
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

Never mind, they do straight up update existing releases and even change the date on them: https://github.com/dotnet/core/commit/a1400df8e678789e5295fb213366c6e1bec2a6f4#diff-72ae7001824195831a84fc7729d796c6681825b1ddaf75bea115095deb098f4a
So I guess we should version check all components, including aspnetcore, runtime and all sdk bands.
