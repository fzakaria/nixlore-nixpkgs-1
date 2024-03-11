From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luajit: adjust defaults LUA_(C)PATH
Date: Mon, 11 Mar 2024 15:14:35 +0000
Message-ID: <286822.rc1519894101@nixpkgs.nixlore.dev>
In-Reply-To: <286822.rc1515261998@nixpkgs.nixlore.dev>
References: <286822@nixpkgs.nixlore.dev> <286822.rc1515261998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286822#discussion_r1519894101
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/hooks/setup-hook.sh b/pkgs/development/interpreters/lua-5/hooks/setup-hook.sh
> @@ -16,13 +16,21 @@ addToLuaSearchPathWithCustomDelimiter() {
> [...]
> +    export "${varName}=${!varName:+${!varName};}${absPattern}"
> +    return;
> +  done
> +
> +  # if the path variable has not yet been set, initialize it to ";;"
> +  # this is a magic value that will be replaced by the default,
> +  # allowing relative modules to be used even when there are system modules.
> +  if [[ -v "${varName}" ]]; then export "${varName}=;;"; fi

also, this code is completely wrong, has been reverted, and i'm making a PR with a fixed version right now.
