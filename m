From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spectre-meltdown-checker: update, updateScript, replace-fail
Date: Wed, 04 Jun 2025 03:36:19 +0000
Message-ID: <404003.rc2125502375@nixpkgs.nixlore.dev>
In-Reply-To: <404003.patch.ccb9ae1decb8@nixpkgs.nixlore.dev>
References: <404003@nixpkgs.nixlore.dev> <404003.patch.ccb9ae1decb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404003#discussion_r2125502375
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spectre-meltdown-checker/package.nix b/pkgs/by-name/sp/spectre-meltdown-checker/package.nix
> @@ -1,26 +1,29 @@
> [...]
>    };
>  
> +  passthru.updateScript = unstableGitUpdater { };
> +
>    prePatch = ''
>      substituteInPlace spectre-meltdown-checker.sh \
> -      --replace /bin/echo ${coreutils}/bin/echo
> +      --replace-fail /bin/echo ${coreutils}/bin/echo

```suggestion
      --replace-fail /bin/echo ${lib.getExe' coreutils "echo"}
