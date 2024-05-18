From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgadmin: Use systemd's LoadCredential for password files
Date: Sat, 18 May 2024 22:01:21 +0000
Message-ID: <312569.rc1605902772@nixpkgs.nixlore.dev>
In-Reply-To: <312569.patch.f324b1521bf8@nixpkgs.nixlore.dev>
References: <312569@nixpkgs.nixlore.dev> <312569.patch.f324b1521bf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312569#discussion_r1605902772
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/pgadmin.nix b/nixos/modules/services/admin/pgadmin.nix
> @@ -181,6 +182,7 @@ in
>          LogsDirectory = "pgadmin";
>          StateDirectory = "pgadmin";
>          ExecStart = "${cfg.package}/bin/pgadmin4";
> +        LoadCredential = [ "initial_password:${cfg.initialPasswordFile}" ] ++ optional cfg.emailServer.enable "email_password:${cfg.emailServer.passwordFile}";

```suggestion
        LoadCredential = [ "initial_password:${cfg.initialPasswordFile}" ]
          ++ optional cfg.emailServer.enable "email_password:${cfg.emailServer.passwordFile}";
```
