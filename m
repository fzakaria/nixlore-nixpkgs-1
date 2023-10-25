From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] benchexec: init at 3.21
Date: Wed, 25 Oct 2023 19:28:56 +0000
Message-ID: <263375.rc1372234260@nixpkgs.nixlore.dev>
In-Reply-To: <263375.rc1372195028@nixpkgs.nixlore.dev>
References: <263375@nixpkgs.nixlore.dev> <263375.rc1372195028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263375#discussion_r1372234260
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/benchexec.nix b/nixos/modules/programs/benchexec.nix
> @@ -0,0 +1,59 @@
> [...]
> +      # See <https://github.com/sosy-lab/benchexec/blob/3.18/doc/INSTALL.md#setting-up-cgroups>.
> +      services = builtins.listToAttrs
> +        (user: {
> +          name = "user@${builtins.toString config.users.users.${user}.uid}";
> +          value.serviceConfig.Delegate = "yes";
> +        })
> +        cfg.users;
> +    };

The goal is to set `Delegate=yes` for every affected user's [`user@.service`](https://www.freedesktop.org/software/systemd/man/latest/user@.service.html). This is according to [the installation instructions of BenchExec](https://github.com/sosy-lab/benchexec/blob/3.18/doc/INSTALL.md#setting-up-cgroups) with the exception that they suggest to do this for all users of the system. The [maintainer commented that it's a good idea to do it per user if possible](https://github.com/sosy-lab/benchexec/pull/791#issuecomment-1772779159).

Now, there might be better ways to achieve this. Happy to learn.
