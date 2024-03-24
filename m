From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/scion: init
Date: Sun, 24 Mar 2024 23:01:17 +0000
Message-ID: <298737.rc1536931295@nixpkgs.nixlore.dev>
In-Reply-To: <298737.patch.99e488e2df09@nixpkgs.nixlore.dev>
References: <298737@nixpkgs.nixlore.dev> <298737.patch.99e488e2df09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298737#discussion_r1536931295
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/scion/scion-dispatcher.nix b/nixos/modules/services/networking/scion/scion-dispatcher.nix
> @@ -0,0 +1,73 @@
> [...]
> +    '';
> +
> +    systemd.services.scion-dispatcher = {
> +      description = "SCION Dispatcher";
> +      after = [ "network-online.target" ];
> +      wants = [ "network-online.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {

The following `ExecStartPre` might be needed for the dispatcher to cleanup old files: 
```
ExecStartPre=/bin/rm -rf /run/shm/dispatcher/
```
> Ref: https://github.com/netsec-ethz/scion-builder/blob/7ee515d2419d6f2f35cec76d83fa33f460ec357a/systemd/scion-dispatcher.service#L12

Im not sure how critical this is but at least wanted to mention it for discussion
