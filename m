From: "scd31" <scd31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chasemapper: init at 1.5.3
Date: Sat, 26 Apr 2025 22:32:32 +0000
Message-ID: <400088.rc2061670087@nixpkgs.nixlore.dev>
In-Reply-To: <400088.rc2061563288@nixpkgs.nixlore.dev>
References: <400088@nixpkgs.nixlore.dev> <400088.rc2061563288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400088#discussion_r2061670087
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/chasemapper.nix b/nixos/modules/services/web-apps/chasemapper.nix
> @@ -0,0 +1,496 @@
> [...]
> +      serviceConfig = {
> +        Type = "simple";
> +        Restart = "always";
> +
> +        DynamicUser = true;
> +        PrivateTmp = true;
> +        WorkingDirectory = cfg.package;
> +        ExecStart = "${exe} --nolog -c ${chaseCfg}";

I did it to make the line length a little saner but I can revert
