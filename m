From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] i3pystatus: unstable-2020-06-12 -> 3.35-unstable-2024-06-13, fix tests, move to by-name
Date: Mon, 15 Jul 2024 18:09:58 +0000
Message-ID: <327430.rc1678215608@nixpkgs.nixlore.dev>
In-Reply-To: <327430.patch.ef1a647f32a3@nixpkgs.nixlore.dev>
References: <327430@nixpkgs.nixlore.dev> <327430.patch.ef1a647f32a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327430#discussion_r1678215608
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/i3/i3pystatus/package.nix b/pkgs/by-name/i3/i3pystatus/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +    makeWrapper ${python3Packages.python.interpreter} $out/bin/${pname}-python-interpreter \
> +      --prefix PYTHONPATH : "$PYTHONPATH" \
> +      ''${makeWrapperArgs[@]}
> +  '';
> +
> +  passthru.updateScript = unstableGitUpdater { };
> +
> +  meta = with lib; {

Remove `with lib;` from top level attribute (inside the `meta` attrset is fine) and subsequent fixes.
