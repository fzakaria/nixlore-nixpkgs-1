From: "ivalery111" <ivalery111@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sobjectizer: init at 5.8.4
Date: Sun, 04 May 2025 07:29:45 +0000
Message-ID: <403862.rc2072542728@nixpkgs.nixlore.dev>
In-Reply-To: <403862.rc2072373848@nixpkgs.nixlore.dev>
References: <403862@nixpkgs.nixlore.dev> <403862.rc2072373848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403862#discussion_r2072542728
X-GitHub-Login: ivalery111
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sobjectizer/package.nix b/pkgs/by-name/so/sobjectizer/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  doCheck = buildTests || buildAll;
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    ctest -C Release --output-on-failure
> +
> +    runHook postCheck
> +  '';

> Does `doCheck = ...` not suffice? Or do you do this just to build the tests in `Release` mode?

Yes, it does. `doCheck` is enough for tests running. Thanks!
