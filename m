From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] slepc: init at 3.22.2
Date: Thu, 13 Mar 2025 23:28:05 +0000
Message-ID: <389678.rc1994426169@nixpkgs.nixlore.dev>
In-Reply-To: <389678.patch.faab78f8d716@nixpkgs.nixlore.dev>
References: <389678@nixpkgs.nixlore.dev> <389678.patch.faab78f8d716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389678#discussion_r1994426169
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slepc/package.nix b/pkgs/by-name/sl/slepc/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +
> +  enableParallelBuilding = true;
> +
> +  installTargets = [ (if withExamples then "install" else "install-lib") ];
> +
> +  nativeInstallCheckInputs = [
> +    mpiCheckPhaseHook
> +  ] ++ lib.optional pythonSupport python3Packages.pythonImportsCheckHook;

Use `lib.optionals`
