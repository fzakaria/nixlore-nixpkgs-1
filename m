From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prosody: 0.12.4 -> 13.0.2
Date: Wed, 25 Jun 2025 17:21:04 +0000
Message-ID: <417221.rc2167241941@nixpkgs.nixlore.dev>
In-Reply-To: <417221.patch.b68d6303c1f9@nixpkgs.nixlore.dev>
References: <417221@nixpkgs.nixlore.dev> <417221.patch.b68d6303c1f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417221#discussion_r2167241941
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -1003,12 +1003,14 @@ in
> [...]
>            User = cfg.user;
>            Group = cfg.group;
> -          Type = "forking";
> +          Type = "simple";
>            RuntimeDirectory = [ "prosody" ];
>            PIDFile = "/run/prosody/prosody.pid";
> -          ExecStart = "${cfg.package}/bin/prosodyctl start";
> +          ExecStart = "${cfg.package}/bin/prosody -F";

Perhaps set `meta.mainProgram = "prosody"`? Then you may 
```suggestion
          ExecStart = "${lib.getExe cfg.package} -F";
```
