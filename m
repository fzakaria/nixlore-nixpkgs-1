From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] parallel-disk-usage (pdu): init at 0.9.0
Date: Sun, 04 Feb 2024 20:05:30 +0000
Message-ID: <280371.rc1477430618@nixpkgs.nixlore.dev>
In-Reply-To: <280371.patch.ea6ea7755051@nixpkgs.nixlore.dev>
References: <280371@nixpkgs.nixlore.dev> <280371.patch.ea6ea7755051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280371#discussion_r1477430618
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

the unit test failure looks like an issue with the test and not the platform and seems to be due to an ordering issue of the nested and flat nodes. an issue upstream needs to be filed. [edit] tho it does consistently fail on aarch64-linux
```
---- multiple_names stdout ----
ACTUAL:
 6          ┌──1 │███████████████████▒▒▒▒▒▒▒░░░░░░                                             │ 25%
 8        ┌─┴0   │██████████████████████████░░░░░░                                             │ 33%
10      ┌─┴nested│████████████████████████████████                                             │ 42%
 1      │ ┌──1   │███░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░                                │  4%
 2      │ ├──2   │██████░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░                                │  8%
 3      │ ├──3   │██████████░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░                                │ 13%
14      ├─┴flat  │█████████████████████████████████████████████                                │ 58%
24    ┌─┴(total) │█████████████████████████████████████████████████████████████████████████████│100%
EXPECTED:
 1        ┌──1   │███░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░                                │  4%
 2        ├──2   │██████░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░                                │  8%
 3        ├──3   │██████████░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░                                │ 13%
14      ┌─┴flat  │█████████████████████████████████████████████                                │ 58%
 6      │   ┌──1 │███████████████████▒▒▒▒▒▒▒░░░░░░                                             │ 25%
 8      │ ┌─┴0   │██████████████████████████░░░░░░                                             │ 33%
10      ├─┴nested│████████████████████████████████                                             │ 42%
24    ┌─┴(total) │█████████████████████████████████████████████████████████████████████████████│100%
```
