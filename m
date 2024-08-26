From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonar-scanner-cli: 4.7.0.2747 -> 6.2.1.4610
Date: Mon, 26 Aug 2024 00:24:49 +0000
Message-ID: <329764.rc1730472902@nixpkgs.nixlore.dev>
In-Reply-To: <329764.rc1726943825@nixpkgs.nixlore.dev>
References: <329764@nixpkgs.nixlore.dev> <329764.rc1726943825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329764#discussion_r1730472902
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sonar-scanner-cli/package.nix b/pkgs/by-name/so/sonar-scanner-cli/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Scanner CLI for SonarQube and SonarCloud";
> +    homepage = "https://github.com/SonarSource/sonar-scanner-cli";
> +    license = lib.licenses.lgpl3Only;
> +    mainProgram = "sonar-scanner";
> +    platforms = lib.platforms.all;

I see. It sounds like I should switch from `jre` to `zulu` then if we want to support Darwin (though I don't see many other packages doing this).

In that case it feels like my local AArch64 Darwin build and manual testing should have failed as well, but it seems to work? This was on an M2 MacBook Pro.

Clojure is in a similar situation where, by the above, it should only work on Linux due to its `jdk` dependency but it works on all Unix platforms (they've manually specified `meta.platforms = lib.platforms.unix` but I've confirmed I can add `clojure` to a dev shell on an AArch64 Darwin machine so the derivation works).

Given the similar nature here, maybe `lib.platforms.unix` would be more correct.
