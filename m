From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stevenblack-blocklist: rev bump and improvements of module + package
Date: Fri, 28 Jun 2024 16:20:34 +0000
Message-ID: <321649.rc1658983063@nixpkgs.nixlore.dev>
In-Reply-To: <321649.rc1658144838@nixpkgs.nixlore.dev>
References: <321649@nixpkgs.nixlore.dev> <321649.rc1658144838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321649#discussion_r1658983063
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stevenblack-blocklist/package.nix b/pkgs/by-name/st/stevenblack-blocklist/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out
> +
> +    cp -R $src $out

I think maybe the best of both worlds would be to provide the repo's `./{hosts,alternates/}` outputs, as that is:

a) the only thing users will care about using
b) provide them as-is from the repo, leaving users free to use them exactly as normal

I do agree that providing source code is not ideal since packages aren't usually intended to provide build procedure code, but only finalized components. Leaving the source is like leaving the makefiles for a C program in the `$out`, which definitely doesn't look right.
