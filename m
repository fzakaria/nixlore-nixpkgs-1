From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postsrsd: 1.12 -> 2.0.10 + corresponding service changes
Date: Sat, 12 Apr 2025 21:46:27 +0000
Message-ID: <397316.rc2040747406@nixpkgs.nixlore.dev>
In-Reply-To: <397316.rc2040689809@nixpkgs.nixlore.dev>
References: <397316@nixpkgs.nixlore.dev> <397316.rc2040689809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397316#discussion_r2040747406
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postsrsd.nix b/nixos/modules/services/mail/postsrsd.nix
> @@ -107,29 +90,42 @@ in
> [...]
> +
>      systemd.services.postsrsd = {
>        description = "PostSRSd SRS rewriting server";
> -      after = [ "network.target" ];
> +      after = [
> +        "network.target"
> +        "postsrsd-generate-secrets.service"
> +      ];

Marking this resolved, as per discussion [here](https://github.com/NixOS/nixpkgs/pull/397316#discussion_r2040689964).
