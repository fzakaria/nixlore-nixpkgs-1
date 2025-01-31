From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailrise: init at 1.4.0
Date: Fri, 31 Jan 2025 22:14:42 +0000
Message-ID: <378359.rc1938039594@nixpkgs.nixlore.dev>
In-Reply-To: <378359.patch.e00db38290d3@nixpkgs.nixlore.dev>
References: <378359@nixpkgs.nixlore.dev> <378359.patch.e00db38290d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378359#discussion_r1938039594
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mailrise/default.nix b/pkgs/development/python-modules/mailrise/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +  propagatedBuildInputs = [ (pkgs.python3.withPackages (pythonPackages: with pythonPackages; [ apprise aiosmtpd pyaml ])) ];
> +  src = pkgs.fetchgit {
> +    url = "https://github.com/YoRyan/mailrise";
> +    rev = "ee40be524f15a50653863983827baae4258d3e0f";
> +    sha256 = "sha256-4y15hENo7tKLTamHKKJ94RES3XUldj1pe+VU6AnLKPE=";
> +  };
> +  meta = {
> +    description = "An SMTP gateway for Apprise notifications";

The description should not start with `An` or `The`
See: https://nixos.org/manual/nixpkgs/stable/#var-meta-description
