From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doh-server: init
Date: Tue, 07 Jan 2025 09:41:41 +0000
Message-ID: <371075.rc1905176581@nixpkgs.nixlore.dev>
In-Reply-To: <371075.patch.ac6178baa2b7@nixpkgs.nixlore.dev>
References: <371075@nixpkgs.nixlore.dev> <371075.patch.ac6178baa2b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371075#discussion_r1905176581
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/doh-server.nix b/nixos/modules/services/networking/doh-server.nix
> @@ -0,0 +1,139 @@
> [...]
> +    systemd.services.doh-server = {
> +      description = "DNS-over-HTTPS Server";
> +      documentation = [ "https://github.com/m13253/dns-over-https" ];
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        AmbientCapabilities = "CAP_NET_BIND_SERVICE";
> +        ExecStart = "${cfg.package}/bin/doh-server -conf ${configFile}";

```suggestion
        ExecStart = "${cfg.package}/bin/doh-server -conf ${cfg.configFile}";
```
