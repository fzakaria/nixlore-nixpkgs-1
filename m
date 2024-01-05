From: "srounce" <srounce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tftui: init at v0.9
Date: Fri, 05 Jan 2024 17:09:15 +0000
Message-ID: <272013.rc1443132538@nixpkgs.nixlore.dev>
In-Reply-To: <272013.rc1439043758@nixpkgs.nixlore.dev>
References: <272013@nixpkgs.nixlore.dev> <272013.rc1439043758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272013#discussion_r1443132538
X-GitHub-Login: srounce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tf/tftui/package.nix b/pkgs/by-name/tf/tftui/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  '';
> +
> +  nativeBuildInputs = with python3.pkgs; [
> +    setuptools
> +    wheel
> +  ];
> +
> +  propagatedBuildInputs = with python3.pkgs; [

I suspect having a default would make usage more cumbersome for everyone who doesn't want it. I did consider this but decided against it as I usually use `terraform.withPlugins` and Terragrunt on a per-project basis so I never actually want the default Terraform from Nixpkgs. It seemed that this most flexible approach was for the user to ensure that something called `terraform` with Terraform-like behaviour (ie. Terragrunt) is available in their `PATH`.
