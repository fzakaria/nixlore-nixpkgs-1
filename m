From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ssh3: init at 0.1.7, nixos/ssh3: init
Date: Tue, 16 Apr 2024 16:00:39 +0000
Message-ID: <274704.rc1567613137@nixpkgs.nixlore.dev>
In-Reply-To: <274704.patch.43c45f828393@nixpkgs.nixlore.dev>
References: <274704@nixpkgs.nixlore.dev> <274704.patch.43c45f828393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274704#discussion_r1567613137
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/ssh3-server.nix b/nixos/modules/services/networking/ssh/ssh3-server.nix
> @@ -0,0 +1,94 @@
> [...]
> +      in
> +      {
> +        description = "SSH3 Daemon";
> +        wantedBy = [ "multi-user.target" ];
> +        after = [ "network.target" "acme-finished-${cfg.domain}.target" ];
> +
> +        serviceConfig = {
> +          ExecStart = "${cfg.package}/bin/ssh3-server ${listenParameters} ${certificateParameters} -url-path ${cfg.urlPath}";

```suggestion
          ExecStart = "${lib.getExe' cfg.package "ssh3-server"} ${listenParameters} ${certificateParameters} -url-path ${cfg.urlPath}";
```
