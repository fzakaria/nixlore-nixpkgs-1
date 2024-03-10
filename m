From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kikit: 1.4.0 -> 1.5.0
Date: Sun, 10 Mar 2024 04:13:29 +0000
Message-ID: <291734.rc1518719069@nixpkgs.nixlore.dev>
In-Reply-To: <291734.rc1503682205@nixpkgs.nixlore.dev>
References: <291734@nixpkgs.nixlore.dev> <291734.rc1503682205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291734#discussion_r1518719069
X-GitHub-Login: jfly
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

Sorry for the delay, I've been traveling. I just updated this PR by adding openscad to `propagatedBuildInputs`. I've confirmed that `nix build .#kikit` still passes.

For the record, I'm not sure if kikit will actually function correctly with this change. I would still expect this line to fail to find an `openscad` binary: https://github.com/yaqwsx/KiKit/blob/v1.5.0/kikit/stencil.py#L271. I just don't know how to test out this codepath by hand. Unless `propagatedBuildInputs` do somehow result in a wrapper getting created with an updated `PATH`? But I'm pretty sure that's not a thing...

I've updated this PR, but I'm going to be pretty MIA for the next couple of weeks (sorry), so I might not be able to respond quickly. @evils, feel free to create a new PR if you need to to get unblocked.
