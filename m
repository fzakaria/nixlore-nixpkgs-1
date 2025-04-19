From: "MichaelXavier" <MichaelXavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic-rest-server: add htpasswd-file setting
Date: Sat, 19 Apr 2025 21:42:24 +0000
Message-ID: <398536.rc2051586065@nixpkgs.nixlore.dev>
In-Reply-To: <398536.patch.b87080e2ab44@nixpkgs.nixlore.dev>
References: <398536@nixpkgs.nixlore.dev> <398536.patch.b87080e2ab44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398536#discussion_r2051586065
X-GitHub-Login: MichaelXavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic-rest-server.nix b/nixos/modules/services/backup/restic-rest-server.nix
> @@ -84,6 +90,7 @@ in
>          ExecStart = ''
>            ${cfg.package}/bin/rest-server \
>            --path ${cfg.dataDir} \
> +          --htpasswd-file ${cfg.htpasswd-file} \

@gabevenberg I think this fails if htpasswd-file is null because it will try to convert it to a string.
