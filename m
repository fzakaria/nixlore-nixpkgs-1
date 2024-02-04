From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] parallel-disk-usage (pdu): init at 0.9.0
Date: Sun, 04 Feb 2024 20:15:03 +0000
Message-ID: <280371.rc1477431829@nixpkgs.nixlore.dev>
In-Reply-To: <280371.rc1477430618@nixpkgs.nixlore.dev>
References: <280371@nixpkgs.nixlore.dev> <280371.rc1477430618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280371#discussion_r1477431829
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

since this is a failing unit test and aarch64-linux should work use:
```nix
# broken due to unit test failure
# https://github.com/KSXGitHub/parallel-disk-usage/issues/xxxx
broken = (stdenv.isLinux && stdenv.isAarch64);
```
rather than `badPlatforms`.
