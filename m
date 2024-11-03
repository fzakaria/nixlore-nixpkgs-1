From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-mail.webadmin: pin wasm-bindgen-cli version
Date: Sun, 03 Nov 2024 13:11:39 +0000
Message-ID: <353360.rc1826979727@nixpkgs.nixlore.dev>
In-Reply-To: <353360.patch.ab9d5220d8a7@nixpkgs.nixlore.dev>
References: <353360@nixpkgs.nixlore.dev> <353360.patch.ab9d5220d8a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353360#discussion_r1826979727
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-mail/webadmin.nix b/pkgs/by-name/st/stalwart-mail/webadmin.nix
> @@ -44,15 +44,19 @@ rustPlatform.buildRustPackage rec {
>      nodejs
>      npmHooks.npmConfigHook
>      tailwindcss
> -    trunk-ng
> -    wasm-bindgen-cli
> +    trunk
> +    (wasm-bindgen-cli.override {

We could possibly leave a small comment whats that about. e.G. that we need to match the version in upstreams cargo.lock and that it should be checked on a version bump.
