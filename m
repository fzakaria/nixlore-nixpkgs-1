From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tectonic, biber-for-tectonic: wrap tectonic with biber-2.17, fix #88067
Date: Wed, 13 Dec 2023 12:59:48 +0000
Message-ID: <273740.rc1425322047@nixpkgs.nixlore.dev>
In-Reply-To: <273740.patch.04f1b554cede@nixpkgs.nixlore.dev>
References: <273740@nixpkgs.nixlore.dev> <273740.patch.04f1b554cede@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273740#discussion_r1425322047
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tectonic/wrapper.nix b/pkgs/tools/typesetting/tectonic/wrapper.nix
> @@ -0,0 +1,61 @@
> [...]
> +      `biber-${version}`, to prevent conflict with the `biber` bundled with
> +      texlive in nixpkgs. Example use:
> +
> +          let
> +            pkgs = <...>; # import nixpkgs here
> +          in pkgs.tectonic-with-biber.override {
> +            biber = pkgs.biberVersions.biber-for-tectonic;
> +          }

Why is this the example use? `biber-for-tectonic` is the default `biber` you use in this wrapper. This whole example is also overwhelming IMO :).
