From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] renode: use buildDotnetModule
Date: Mon, 23 Jun 2025 12:11:41 +0000
Message-ID: <419116.rc2161473942@nixpkgs.nixlore.dev>
In-Reply-To: <419116.patch.5bb23b5abbd6@nixpkgs.nixlore.dev>
References: <419116@nixpkgs.nixlore.dev> <419116.patch.5bb23b5abbd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419116#discussion_r2161473942
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/renode/package.nix b/pkgs/by-name/re/renode/package.nix
> @@ -1,99 +1,106 @@
> [...]
> +  '';
> 
> -    substituteInPlace "$out/libexec/renode/renode-test" \
> -      --replace '$PYTHON_RUNNER' '${python3Packages.python}/bin/python3'
> +  executables = [ "Renode" ];
> 
> -    runHook postInstall
> +  postFixup = ''

Should this be pre-fixup or part of the install phase?  It looks like an installation action.
