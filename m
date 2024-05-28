From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teller: 1.5.6 -> 2.0.7
Date: Tue, 28 May 2024 14:45:10 +0000
Message-ID: <314308.rc1617388770@nixpkgs.nixlore.dev>
In-Reply-To: <314308.rc1617383420@nixpkgs.nixlore.dev>
References: <314308@nixpkgs.nixlore.dev> <314308.rc1617383420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314308#discussion_r1617388770
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/teller/default.nix b/pkgs/development/tools/teller/default.nix
> @@ -1,70 +1,57 @@
> [...]
> -    fi
> +  doCheck = false;
>  
> -    runHook postCheck
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    $out/bin/teller --version 2>&1 | grep ${version};
>    '';

Something must be off with the displayed diff, because it shows me a loose `runHook postCheck` and an empty `checkPhase`.  Was that indeed what you meant?
