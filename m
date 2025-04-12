From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postsrsd: 1.12 -> 2.0.10 + corresponding service changes
Date: Sat, 12 Apr 2025 21:45:56 +0000
Message-ID: <397316.rc2040747155@nixpkgs.nixlore.dev>
In-Reply-To: <397316.rc2040689964@nixpkgs.nixlore.dev>
References: <397316@nixpkgs.nixlore.dev> <397316.rc2040689964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397316#discussion_r2040747155
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postsrsd.nix b/nixos/modules/services/mail/postsrsd.nix
> @@ -107,29 +90,42 @@ in
> [...]
> +        "postsrsd-generate-secrets.service"
> +      ];
>        before = [ "postfix.service" ];
>        wantedBy = [ "multi-user.target" ];
> -
> -      path = [ pkgs.coreutils ];
> +      requires = [ "postsrsd-generate-secrets.service" ];
> +      confinement.enable = true;

I'd like to leave it this way. I get the sense that upstream would like us to run the service unprivileged (see [docs](https://github.com/roehling/postsrsd/blob/a20e0b646c87f13cc013dd8aa8c221283a5a06b1/doc/postsrsd.conf#L159-L177) and the [default setuid/setgid](https://github.com/roehling/postsrsd/blob/65141d580f2c215bb700a7d8cbadc9ef829f6b71/src/main.c#L66)).
