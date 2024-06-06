From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Add YourKit-JavaProfiler
Date: Thu, 06 Jun 2024 17:43:30 +0000
Message-ID: <277811.rc1629974432@nixpkgs.nixlore.dev>
In-Reply-To: <277811.patch.47418c6b9b2e@nixpkgs.nixlore.dev>
References: <277811@nixpkgs.nixlore.dev> <277811.patch.47418c6b9b2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277811#discussion_r1629974432
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yourkit-java/package.nix b/pkgs/by-name/yo/yourkit-java/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Award winning, fully featured low overhead profiler for Java EE and Java SE platforms";
> +    homepage = "https://www.yourkit.com";
> +    changelog = "https://www.yourkit.com/changes/";
> +    license = licenses.unfree;
> +    mainProgram = "yourkit-java-profiler";
> +    platforms = platforms.linux;

This should be more restrictive.

```suggestion
    platforms = attrNames arches;
```
