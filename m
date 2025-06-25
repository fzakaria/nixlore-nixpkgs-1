From: "rrvsh" <rrvsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librechat: init module
Date: Wed, 25 Jun 2025 18:44:23 +0000
Message-ID: <412668.rc2167381405@nixpkgs.nixlore.dev>
In-Reply-To: <412668.rc2134587620@nixpkgs.nixlore.dev>
References: <412668@nixpkgs.nixlore.dev> <412668.rc2134587620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412668#discussion_r2167381405
X-GitHub-Login: rrvsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/librechat.nix b/nixos/modules/services/web-apps/librechat.nix
> @@ -0,0 +1,159 @@
> [...]
> +    networking.firewall.allowedTCPPorts = lib.optional cfg.openFirewall cfg.port;
> +    systemd.tmpfiles.settings."10-librechat"."${cfg.logDir}".d = {
> +      mode = "0755";
> +      inherit (cfg) user group;
> +    };
> +    systemd.services.librechat = {
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "tmpfiles.target" ];

What would be your thoughts on a design where each optional service is a submodule like the database, and each have createLocally, host port etc. attributes:

```nix
services.librechat.meilisearch = {
# Use this to set e.g. the service after and env vars
enable = true;
createLocally = true; # will set up the service
host = null;
port = null; 
};
# or
services.librechat.meilisearch = {
enable = true;
createLocally = false; # assert that host/port is not set if this is set or override the below if this is true
host = 192.168.0.2;
port = 1234; 
};
```
