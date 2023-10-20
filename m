From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdc: 11.4.0 -> 13.2.0, bootstrap from gdc11
Date: Fri, 20 Oct 2023 10:31:04 +0000
Message-ID: <261947.rc1366794979@nixpkgs.nixlore.dev>
In-Reply-To: <261947.patch.d78769520db7@nixpkgs.nixlore.dev>
References: <261947@nixpkgs.nixlore.dev> <261947.patch.d78769520db7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261947#discussion_r1366794979
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16245,15 +16245,57 @@ with pkgs;
> [...]
> +  gdc13 = wrapCC (gcc13.cc.override {
> +    name = "gdc";
> +    langCC = true;
> +    langC = true;
> +    langD = true;
> +    profiledCompiler = false;
> +    gdc = gdc11; # gdc>=12 requires gdc to bootstrap
> +    stdenv =

This was copied from gnat's x86_64-darwin support (#209423) but I don't know why it doesn't work without. @boeyms would you be able to help?
