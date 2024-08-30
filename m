From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent-nox: init
Date: Fri, 30 Aug 2024 14:29:42 +0000
Message-ID: <337109.rc1738789291@nixpkgs.nixlore.dev>
In-Reply-To: <337109.rc1738109721@nixpkgs.nixlore.dev>
References: <337109@nixpkgs.nixlore.dev> <337109.rc1738109721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337109#discussion_r1738789291
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent-nox.nix b/nixos/modules/services/torrent/qbittorrent-nox.nix
> @@ -0,0 +1,102 @@
> [...]
> +  config = lib.mkIf cfg.enable {
> +    networking.firewall = lib.mkIf cfg.openFirewall { allowedTCPPorts = [ cfg.port ]; };
> +
> +    systemd = {
> +      services.qbittorrent-nox = {
> +        description = "qBittorrent-nox service";
> +        documentation = [ "man:qbittorrent-nox(1)" ];
> +        after = [ "network.target" ];

Yeah, I think not using the upstream unit is completely fine, I was referring to the unit dependencies only.
I believe these need fixing, `After=network.target` is insufficient in my experience.

```
Wants=network-online.target
After=network-online.target nss-lookup.target
```

is what upstream ships (actually, they also include `After=local-fs.target` but that's unnecessary afaik) & what they recommend in the documentation you linked, unless I'm misunderstanding you.
