From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Thu, 31 Oct 2024 21:55:20 +0000
Message-ID: <332699.rc1825214050@nixpkgs.nixlore.dev>
In-Reply-To: <332699@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1825214050
X-GitHub-Login: h7x4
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

Would it make sense to move this block to `"${serviceName}-dbinit"`, so all of the database initialization is collected into one place?
