From: "ForgottenBeast" <ForgottenBeast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vanguards: init at 0.3.1
Date: Thu, 03 Oct 2024 09:17:06 +0000
Message-ID: <345996.rc1785900339@nixpkgs.nixlore.dev>
In-Reply-To: <345996.rc1785245368@nixpkgs.nixlore.dev>
References: <345996@nixpkgs.nixlore.dev> <345996.rc1785245368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345996#discussion_r1785900339
X-GitHub-Login: ForgottenBeast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vanguards/package.nix b/pkgs/by-name/va/vanguards/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  doCheck = false;
> +  src = pkgs.fetchFromGitHub {
> +    owner = "mikeperry-tor";
> +    repo = pname;
> +    rev = "c3961ac40ca0bce67f79bc76021f5817730033b8";
> +    sha256 = "sha256-y5WwDLn2asYcA5hTl++UVeH5KZ8VRP4sMIjRv9y7GVE=";
> +  };
> +  propagatedBuildInputs = with vgpkgs; [

I am not sure I understand what you mean by "dangling on its own". The source repository does not have a requirements list or poetry equivalent so I had to explicitly add both of those libraries this way.

If I remove this bit the build fails with the following error message (linked with the removal of ipaddress I should think)

ERROR: Could not find a version that satisfies the requirement ipaddress>=1.0.17; python_version < "3" (from vanguards==0.3.1) (from versions: none)
ERROR: No matching distribution found for ipaddress>=1.0.17; python_version < "3" (from vanguards==0.3.1)

I used nixfmt on the derivation file and I am trying my best to make it more readable, do you have specific, actionable advice to point me in the right direction in order to improve readability?
