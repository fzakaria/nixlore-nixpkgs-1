From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dnspy: init at 6.5.1
Date: Tue, 24 Dec 2024 02:16:52 +0000
Message-ID: <348390.rc1896293921@nixpkgs.nixlore.dev>
In-Reply-To: <348390.rc1896198340@nixpkgs.nixlore.dev>
References: <348390@nixpkgs.nixlore.dev> <348390.rc1896198340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348390#discussion_r1896293921
X-GitHub-Login: GGG-KILLER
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

Yeah, ideally we should check every single version, but since your PR is only about the windows part so you can add only that part if you want.
