From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tlsrouter: init
Date: Mon, 17 Mar 2025 14:18:17 +0000
Message-ID: <390619.rc1998841264@nixpkgs.nixlore.dev>
In-Reply-To: <390619.patch.1275cec70089@nixpkgs.nixlore.dev>
References: <390619@nixpkgs.nixlore.dev> <390619.patch.1275cec70089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390619#discussion_r1998841264
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tl/tlsrouter/package.nix b/pkgs/by-name/tl/tlsrouter/package.nix
> @@ -0,0 +1,33 @@
> +{
> +  buildGo124Module,
> +  fetchFromGitHub,
> +  lib,
> +  nix-update-script,
> +}:
> +
> +buildGo124Module {

```suggestion
buildGoModule {
```
Unless you want to manually keep changing to newer version of go each time / unless on the lastest version of go it doesn't work, this should be `buildGoModule`  to default to the latest available.

Also, the title needs to have the version at which the package is inited at, just like the commit name.
