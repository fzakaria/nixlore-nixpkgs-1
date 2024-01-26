From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: set LimitNOFILE
Date: Fri, 26 Jan 2024 22:46:19 +0000
Message-ID: <283981.rc1468215628@nixpkgs.nixlore.dev>
In-Reply-To: <283981.rc1467615725@nixpkgs.nixlore.dev>
References: <283981@nixpkgs.nixlore.dev> <283981.rc1467615725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283981#discussion_r1468215628
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -133,6 +133,7 @@ let
>          RestartSec = 20;
>          EnvironmentFile = [ "/var/lib/mastodon/.secrets_env" ] ++ cfg.extraEnvFiles;
>          WorkingDirectory = cfg.package;
> +        LimitNOFILE = "1024000";

I was just curious why that number, it looks like its just some arbitrary large number
