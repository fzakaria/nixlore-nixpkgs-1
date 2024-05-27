From: "eskytthe" <eskytthe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kube-state-metrics: init at 2.12.0
Date: Mon, 27 May 2024 14:36:20 +0000
Message-ID: <314208.rc1616136439@nixpkgs.nixlore.dev>
In-Reply-To: <314208.rc1614789924@nixpkgs.nixlore.dev>
References: <314208@nixpkgs.nixlore.dev> <314208.rc1614789924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314208#discussion_r1616136439
X-GitHub-Login: eskytthe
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

Thanks @SebTM - so like this? Did check https://github.com/kubernetes/kube-state-metrics/tree/main/tests/e2e where there seems to be several small tests based on some kind. But yes it does not kind of work in our NixOS environment. Maybe I will later try to contact upstream. But for now this work for us. We have used kube-state-metrics for > 4 years now so about time time to upstream :-).
