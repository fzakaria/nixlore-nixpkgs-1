From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wild: init at 0.7.0
Date: Wed, 05 Nov 2025 16:45:31 +0000
Message-ID: <414558.rc2495318226@nixpkgs.nixlore.dev>
In-Reply-To: <414558.patch.d538006b4862@nixpkgs.nixlore.dev>
References: <414558@nixpkgs.nixlore.dev> <414558.patch.d538006b4862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414558#discussion_r2495318226
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6870,6 +6870,20 @@ with pkgs;
> [...]
> +      bintools = wild;
> +      extraBuildCommands = ''
> +        wrap wild ${ldWrapper} ${lib.getExe buildPackages.wild}
> +        wrap ld.wild ${ldWrapper} ${lib.getExe buildPackages.wild}
> +        wrap ${stdenv.cc.bintools.targetPrefix}ld.wild ${ldWrapper} ${lib.getExe buildPackages.wild}
> +        wrap ${stdenv.cc.bintools.targetPrefix}ld ${ldWrapper} ${lib.getExe buildPackages.wild}
> +      '';
> +    };

I think this is best for now, thanks. A mass rebuild that no one has bothered to do yet is make the list of linkers in the wrapper extensible, so one just needs to add `[ "wild" "ld.wild" ]` as an augment.

That will make there very light-weight, and avoid having to fish out `ld-wrapper.sh`.
