From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chasemapper: init at 1.5.3
Date: Mon, 28 Apr 2025 04:09:57 +0000
Message-ID: <400088.rc2062860354@nixpkgs.nixlore.dev>
In-Reply-To: <400088.rc2062728514@nixpkgs.nixlore.dev>
References: <400088@nixpkgs.nixlore.dev> <400088.rc2062728514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400088#discussion_r2062860354
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/chasemapper.nix b/nixos/modules/services/web-apps/chasemapper.nix
> @@ -0,0 +1,495 @@
> [...]
> +    systemd.services.chasemapper = {
> +      serviceConfig = {
> +        Type = "simple";
> +        Restart = "always";
> +
> +        DynamicUser = true;
> +        PrivateTmp = true;
> +        WorkingDirectory = cfg.package;

If you have set that directive, there must be a reason, isn't it?
What is weird is that it is set on a read-only directory.
