From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yazi-unwrapped: build new yazi-cli tool
Date: Mon, 24 Jun 2024 08:08:37 +0000
Message-ID: <321937.rc1650539864@nixpkgs.nixlore.dev>
In-Reply-To: <321937.rc1650271559@nixpkgs.nixlore.dev>
References: <321937@nixpkgs.nixlore.dev> <321937.rc1650271559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321937#discussion_r1650539864
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi-unwrapped/package.nix b/pkgs/by-name/ya/yazi-unwrapped/package.nix
> @@ -25,6 +25,8 @@ rustPlatform.buildRustPackage rec {
>  
>    env.YAZI_GEN_COMPLETIONS = true;
>  
> +  cargoBuildFlags = ["-p" "yazi-fm" "-p" "yazi-cli"];

So do you think we should just wait for the next release or do we add a message like this:

```nix
  # remove in the next release
  cargoBuildFlags = ["-p" "yazi-fm" "-p" "yazi-cli"];
```
