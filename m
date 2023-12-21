From: "selfuryon" <selfuryon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eigenlayer: init at 0.5.0
Date: Thu, 21 Dec 2023 12:41:34 +0000
Message-ID: <267696.rc1434024992@nixpkgs.nixlore.dev>
In-Reply-To: <267696.rc1418567043@nixpkgs.nixlore.dev>
References: <267696@nixpkgs.nixlore.dev> <267696.rc1418567043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267696#discussion_r1434024992
X-GitHub-Login: selfuryon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eigenlayer-cli/package.nix b/pkgs/by-name/ei/eigenlayer-cli/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  subPackages = [ "cmd/eigenlayer" ];
> +
> +  # Can't pass tests due to mockgen generation
> +  doCheck = false;
> +
> +  postInstall = ''
> +    mv $out/bin/eigenlayer $out/bin/eigenlayer-cli
> +  '';

Good point, I revert it to `eigenlayer`. Indeed, in docs they call it `eigenlayer cli`, but the program is called `eigenlayer` anyway.
