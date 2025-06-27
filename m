From: "weirdrock" <weirdrock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rimsort: init at 1.0.30
Date: Fri, 27 Jun 2025 20:10:06 +0000
Message-ID: <418507.rc2172804847@nixpkgs.nixlore.dev>
In-Reply-To: <418507.rc2172280121@nixpkgs.nixlore.dev>
References: <418507@nixpkgs.nixlore.dev> <418507.rc2172280121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418507#discussion_r2172804847
X-GitHub-Login: weirdrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rimsort/package.nix b/pkgs/by-name/ri/rimsort/package.nix
> @@ -0,0 +1,157 @@
> [...]
> +
> +  buildInputs =
> +    [
> +      todds
> +      steamfiles
> +    ]
> +    ++ builtins.attrValues {
> +      inherit (python3Packages)

That doesn't work properly. `steam` is imported to create the custom `steam-run`, and that takes precedence over `python3Packages.steam` when using `with`. I felt this was the cleanest way.
