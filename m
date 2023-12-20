From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librenms-agent: init, nixos/librenms-agent: init
Date: Wed, 20 Dec 2023 18:20:08 +0000
Message-ID: <271427.rc1433041594@nixpkgs.nixlore.dev>
In-Reply-To: <271427.rc1433004315@nixpkgs.nixlore.dev>
References: <271427@nixpkgs.nixlore.dev> <271427.rc1433004315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271427#discussion_r1433041594
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librenms-agent/package.nix b/pkgs/by-name/li/librenms-agent/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    runHook preInstall
> +
> +    install -D -m 0750 check_mk_agent -t $out/bin/
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.tests = nixosTests.librensm-agent;

@pbsds , thanks for catching that. 🤦🏻‍♂️ 

How did you get the build to fail? For me both building locally via `nix-build . -A librenms-agent` and later `nix run nixpkgs#nixpkgs-review pr 271427` did not trigger any errors.

I was also not aware that `-` turns into `.`.
