From: "scottbot95" <scottbot95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix array handling in rust hooks
Date: Fri, 12 Jul 2024 17:04:26 +0000
Message-ID: <326365.rc1676210244@nixpkgs.nixlore.dev>
In-Reply-To: <326365.rc1675561888@nixpkgs.nixlore.dev>
References: <326365@nixpkgs.nixlore.dev> <326365.rc1675561888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326365#discussion_r1676210244
X-GitHub-Login: scottbot95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/cargo-build-hook.sh b/pkgs/build-support/rust/hooks/cargo-build-hook.sh
> @@ -43,7 +43,8 @@ cargoBuildHook() {
>          ${cargoBuildProfileFlag} \
>          ${cargoBuildNoDefaultFeaturesFlag} \
>          ${cargoBuildFeaturesFlag} \
> -        ${cargoBuildFlags}
> +        ${cargoBuildFlags} \
> +        ${cargoBuildFlagsArray[@]}

Oh you're right, good catch.
