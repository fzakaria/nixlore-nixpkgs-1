From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luajit: adjust defaults LUA_(C)PATH
Date: Wed, 06 Mar 2024 22:59:02 +0000
Message-ID: <286822.rc1515261998@nixpkgs.nixlore.dev>
In-Reply-To: <286822.patch.0c9417100fb3@nixpkgs.nixlore.dev>
References: <286822@nixpkgs.nixlore.dev> <286822.patch.0c9417100fb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286822#discussion_r1515261998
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

this should to be done *before* adding other patterns to the path.

also, this is my code, why does it show it being added as if you wrote it?
