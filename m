From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonar-scanner-cli: 4.7.0.2747 -> 6.2.1.4610
Date: Mon, 26 Aug 2024 17:14:16 +0000
Message-ID: <329764.rc1731547043@nixpkgs.nixlore.dev>
In-Reply-To: <329764.rc1726943825@nixpkgs.nixlore.dev>
References: <329764@nixpkgs.nixlore.dev> <329764.rc1726943825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329764#discussion_r1731547043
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

Hmm I think we should go with `lib.platforms.unix` then instead of inheriting `jre.meta.platforms` then since it's the more correct thing to show (and it doesn't have an effect on actual eval anyways).

This omits Windows which seems like the right thing to do as the package relies on native build inputs that don't support Windows.
