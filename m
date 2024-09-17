From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarnInstallHook: fix temporary directory location
Date: Tue, 17 Sep 2024 19:33:45 +0000
Message-ID: <342608.rc1763796396@nixpkgs.nixlore.dev>
In-Reply-To: <342608.patch.c499cb13990a@nixpkgs.nixlore.dev>
References: <342608@nixpkgs.nixlore.dev> <342608.patch.c499cb13990a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342608#discussion_r1763796396
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/yarn-install-hook.sh b/pkgs/build-support/node/fetch-yarn-deps/yarn-install-hook.sh
> @@ -17,7 +17,7 @@ yarnInstallHook() {
>          --offline
>      )
>  
> -    local -r tmpDir="$(mktemp -d yarnInstallHook.XXXXXX)"

Thanks for catching that. I wonder why we used a temporary directory at all, but I don't mind that much now.
