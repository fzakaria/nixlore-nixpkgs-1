From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Fri, 01 Nov 2024 12:27:21 +0000
Message-ID: <332699.rc1825764691@nixpkgs.nixlore.dev>
In-Reply-To: <332699.rc1825214050@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev> <332699.rc1825214050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1825764691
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

I'm not sure I understand your answer correctly. The `requires = [ "${serviceName}-dbinit.service" ]` and `after = [ "${serviceName}-dbinit.service" ]` should ensure that the services only can run when the database initialization has taken place and exits successfully.

It's a bit awkward to store a file on a local server stating that a remote database has been initialized, but that's a separate issue.
