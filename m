From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocis-bin: init at 5.0.0
Date: Thu, 21 Mar 2024 07:17:20 +0000
Message-ID: <296679.rc1533345054@nixpkgs.nixlore.dev>
In-Reply-To: <296679.patch.427bf67bed80@nixpkgs.nixlore.dev>
References: <296679@nixpkgs.nixlore.dev> <296679.patch.427bf67bed80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296679#discussion_r1533345054
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ocis.nix b/nixos/modules/services/web-apps/ocis.nix
> @@ -0,0 +1,114 @@
> [...]
> +        OCIS_CONFIG_DIR = "${cfg.stateDir}/config";
> +        OCIS_BASE_DATA_PATH = "${cfg.stateDir}";
> +      };
> +      serviceConfig = {
> +        Type = "simple";
> +        ExecStart = "${lib.Exe cfg.package} server";
> +        WorkingDirectory = cfg.stateDir;
> +        DynamicUser = true;

I don't think that `DynamicUser = true` is appropriate for an application like OCIS. 

By its nature as a file managing app, OCIS could have *a lot* in the state dir. And using `DynamicUser` can cause a `chown` to happen on the whole state dir which could take a very long time.

* ref 1: https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#DynamicUser=
* ref 2: https://0pointer.net/blog/dynamic-users-with-systemd.html

I think a static (and user overrideable) user+group id should be used.
