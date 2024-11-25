From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zammad: 6.3.1 -> 6.4.0
Date: Mon, 25 Nov 2024 23:06:06 +0000
Message-ID: <355199.rc1857454304@nixpkgs.nixlore.dev>
In-Reply-To: <355199.patch.d95aee96e15c@nixpkgs.nixlore.dev>
References: <355199@nixpkgs.nixlore.dev> <355199.patch.d95aee96e15c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355199#discussion_r1857454304
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/misc/zammad/default.nix b/pkgs/applications/networking/misc/zammad/default.nix
> @@ -106,7 +85,7 @@ stdenv.mkDerivation {
>      rubyEnv
>      rubyEnv.wrappedRuby
>      rubyEnv.bundler
> -    yarn
> +    pnpm.configHook
>      nodejs
>      procps
>      cacert

```suggestion
  nativeBuildInputs = [
    pnpm.configHook
    nodejs
    procps
    cacert
```

I just thought about the `buildInputs` and suspected that these inputs could actually be `nativeBuildInputs`.

Based on this PR, I moved these inputs to the `nativeBuildInputs` and deployed my test Zammad with them and it works as expected. The NixOS test also runs without any problems when these inputs are moved to the `nativeBuildInputs`.
