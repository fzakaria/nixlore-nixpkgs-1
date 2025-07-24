From: "ZepsiZola" <ZepsiZola@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ATLauncher 3.4.38.2 -> 3.4.40.1 (Update fixes bug)
Date: Thu, 24 Jul 2025 22:23:44 +0000
Message-ID: <424680.rc2229705563@nixpkgs.nixlore.dev>
In-Reply-To: <424680.rc2214320729@nixpkgs.nixlore.dev>
References: <424680@nixpkgs.nixlore.dev> <424680.rc2214320729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424680#discussion_r2229705563
X-GitHub-Login: ZepsiZola
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atlauncher/package.nix b/pkgs/by-name/at/atlauncher/package.nix
> @@ -24,25 +25,46 @@ let
> [...]
> +    org.gradle.java.installations.auto-detect=false
> +    EOF
> +
> +    # Exclude UI tests
>      sed -i "/test {/a\    exclude '**/BasicLauncherUiTest.class'" build.gradle
> +
> +    # Re-add rootProject.name
> +    sed -i 's|^rootProject\.name = .*|rootProject.name = "ATLauncher"|' settings.gradle

It was removed in the `sed` commands in line 39 and 40 from what I remember. A bit unelegant. It can be changed so that it is not removed in the first place I think.
