From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Fri, 01 Nov 2024 11:22:37 +0000
Message-ID: <332699.rc1825715538@nixpkgs.nixlore.dev>
In-Reply-To: <332699.rc1825214050@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev> <332699.rc1825214050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1825715538
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/libeufin/common.nix b/nixos/modules/services/libeufin/common.nix
> @@ -0,0 +1,161 @@
> [...]
> +              # only register initial accounts once
> +              if [ ! -e /var/lib/${serviceName}/init ]; then
> +                ${initialAccountRegistration}
> +
> +                touch /var/lib/${serviceName}/init
> +                echo "Bank initialisation complete"
> +              fi
> +            '';

It does make sense, but in that case the service should always start, even when both databases are remote and no initialization happens.
