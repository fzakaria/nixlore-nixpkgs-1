From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix array handling in rust hooks
Date: Fri, 12 Jul 2024 09:11:25 +0000
Message-ID: <326365.rc1675561888@nixpkgs.nixlore.dev>
In-Reply-To: <326365.patch.7d59266d33e9@nixpkgs.nixlore.dev>
References: <326365@nixpkgs.nixlore.dev> <326365.patch.7d59266d33e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326365#discussion_r1675561888
X-GitHub-Login: chayleaf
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

doesn't this have to be

```suggestion
        "${cargoBuildFlagsArray[@]}"
```

?

and for consistency's sake, perhaps it's better to do

```suggestion
        ${cargoBuildFlagsArray+"${cargoBuildFlagsArray[@]}"}
```
