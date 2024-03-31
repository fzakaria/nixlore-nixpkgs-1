From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-meta: init at 0.2.0
Date: Sun, 31 Mar 2024 13:02:18 +0000
Message-ID: <296718.rc1545653415@nixpkgs.nixlore.dev>
In-Reply-To: <296718.patch.5effc7956aca@nixpkgs.nixlore.dev>
References: <296718@nixpkgs.nixlore.dev> <296718.patch.5effc7956aca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296718#discussion_r1545653415
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-meta.nix b/nixos/modules/services/matrix/mautrix-meta.nix
> @@ -0,0 +1,489 @@
> [...]
> +        };
> +          "${metaName name}" = {
> +            description = "Mautrix-Meta bridge - ${metaName name}";
> +            wantedBy = [ "multi-user.target" ];
> +            wants = [ "network-online.target" ] ++ cfg.serviceDependencies;
> +            after = [ "network-online.target" ] ++ cfg.serviceDependencies;
> +
> +            environment.HOME = fullDataDir cfg;

If we are doing this is is probably best to just configure the user's home directory.
