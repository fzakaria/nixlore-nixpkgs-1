From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omniorbpy: init at 4.3.2
Date: Mon, 25 Mar 2024 10:12:03 +0000
Message-ID: <298875.rc1537347489@nixpkgs.nixlore.dev>
In-Reply-To: <298875.rc1537324026@nixpkgs.nixlore.dev>
References: <298875@nixpkgs.nixlore.dev> <298875.rc1537324026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298875#discussion_r1537347489
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omniorbpy/package.nix b/pkgs/by-name/om/omniorbpy/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  doInstallCheck = true;
> +  postInstallCheck = ''
> +    export PYTHONPATH=$out/${python3.sitePackages}:${omniorb}/${python3.sitePackages}:$PYTHONPATH
> +    ${lib.getExe python3} -c "import omniidl_be.cxx; import omniidl_be.python"
> +  '';
> +
> +
> +  meta = with lib; {

I don't think so, as I'm using this only as a build & runtime dependency, from programs in omniorb.
And `/nix/store/kilz7w3kaggiv1wc1nnd5lqbwa5c00vh-omniorbpy-4.3.2` has no `bin`, only `include` and `lib/python3.11/site-packages/`
