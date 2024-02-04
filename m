From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] parallel-disk-usage (pdu): init at 0.9.0
Date: Sun, 04 Feb 2024 20:23:03 +0000
Message-ID: <280371.rc1477432797@nixpkgs.nixlore.dev>
In-Reply-To: <280371.rc1477430618@nixpkgs.nixlore.dev>
References: <280371@nixpkgs.nixlore.dev> <280371.rc1477430618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280371#discussion_r1477432797
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parallel-disk-usage/package.nix b/pkgs/by-name/pa/parallel-disk-usage/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  meta = with lib; {
> +    description = "Highly parallelized, blazing fast directory tree analyzer";
> +    homepage = "https://github.com/KSXGitHub/parallel-disk-usage";
> +    license = licenses.asl20;
> +    maintainers = [maintainers.peret];
> +    mainProgram = "pdu";
> +    platforms = platforms.all;
> +    badPlatforms = ["aarch64-linux"];

and remove `platforms = platforms.all;` as that is not correct. leaving it blank will provide the default set of rust platforms, which is a subset of `platforms.all`.
