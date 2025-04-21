From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] apparmor: 4.0.3 -> 4.1.0, rewrite
Date: Mon, 21 Apr 2025 10:57:29 +0000
Message-ID: <400430.rc2052259838@nixpkgs.nixlore.dev>
In-Reply-To: <400430.rc2052243699@nixpkgs.nixlore.dev>
References: <400430@nixpkgs.nixlore.dev> <400430.rc2052243699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400430#discussion_r2052259838
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libapparmor/package.nix b/pkgs/by-name/li/libapparmor/package.nix
> @@ -0,0 +1,144 @@
> [...]
> +  '';
> +
> +  strictDeps = true;
> +
> +  nativeBuildInputs =
> +    [
> +      buildPackages.perl540Packages.PodChecker # validate manuals (on build machine)
> +      buildPackages.perl540Packages.podlators # build manuals (on build machine)

Actually, why does it need to use `buildPackages`? `nativeBuildInputs` should run on build machine and these are not compilers. It cross-compiles fine for me with just `perl540Packages.PodChecker perl540Packages.podlators` in native build inputs.
