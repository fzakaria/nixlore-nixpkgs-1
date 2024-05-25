From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kube-state-metrics: init at 2.12.0
Date: Sat, 25 May 2024 17:43:35 +0000
Message-ID: <314208.rc1614789924@nixpkgs.nixlore.dev>
In-Reply-To: <314208.patch.e20a245c698e@nixpkgs.nixlore.dev>
References: <314208@nixpkgs.nixlore.dev> <314208.patch.e20a245c698e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314208#discussion_r1614789924
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kube-state-metrics/package.nix b/pkgs/by-name/ku/kube-state-metrics/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-EBSlufgzT4zgxTO5B0/RHHJJ2GgtU3U9ypd1QjC3knE=";
> +  };
> +
> +  excludedPackages = [ "./tools" ];
> +
> +  preCheck = ''
> +    rm -r tests/e2e

Could you do `doCheck = false;` instead if there are no other tests (had a short look) or open an issue to provide a command to run only the not e2e-tests and change the command in checkPhase to that if solved upstream?
