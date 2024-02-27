From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kikit: 1.4.0 -> 1.5.0
Date: Tue, 27 Feb 2024 06:04:48 +0000
Message-ID: <291734.rc1503682205@nixpkgs.nixlore.dev>
In-Reply-To: <291734.patch.9f7c981becda@nixpkgs.nixlore.dev>
References: <291734@nixpkgs.nixlore.dev> <291734.patch.9f7c981becda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291734#discussion_r1503682205
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kikit/default.nix b/pkgs/by-name/ki/kikit/default.nix
> @@ -55,6 +56,10 @@ buildPythonApplication rec {
>      versioneer
>      bc
>      zip
> +    # OpenSCAD is an optional dependency (see
> +    # https://github.com/yaqwsx/KiKit/blob/v1.5.0/docs/installation/intro.md#optional-dependencies),
> +    # but is needed to run unit tests.
> +    openscad

i think this'd be more appropriate in `nativeCheckInputs` as it's only used as a check dependency
if you want to use it as an optional runtime dependency as well, you could put it in `propagatedBuildInputs`
note that that will increase the closure size by 0.1G
