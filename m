From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dnspy: init at 6.5.1
Date: Mon, 23 Dec 2024 23:24:26 +0000
Message-ID: <348390.rc1896198340@nixpkgs.nixlore.dev>
In-Reply-To: <348390.patch.177cad2cbe2f@nixpkgs.nixlore.dev>
References: <348390@nixpkgs.nixlore.dev> <348390.patch.177cad2cbe2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348390#discussion_r1896198340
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

Need to add this to the check that says whether it's up to date or not, because I think a desktop version can be released without the SDK changing.
