From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doh-server: init
Date: Tue, 07 Jan 2025 11:00:38 +0000
Message-ID: <371075.rc1905283055@nixpkgs.nixlore.dev>
In-Reply-To: <371075.rc1905175612@nixpkgs.nixlore.dev>
References: <371075@nixpkgs.nixlore.dev> <371075.rc1905175612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371075#discussion_r1905283055
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/doh-server.md b/nixos/modules/services/networking/doh-server.md
> @@ -0,0 +1,64 @@
> [...]
> +
> +```nix
> +services.doh-server = {
> +  enable = true;
> +  settings = {
> +    listen = [ ":443" ];
> +    upstream = [ "udp:1.1.1.1:53" ];
> +    cert = "/path/to/cert.crt";

> Maybe `systemd.services.doh-server` should configure `requires` and `after` instead of `requiredBy` and `before`?

It's probably should be
```
wants = [ "acme-finished-${domain}.target" ]
after = [ "acme-${domain}.service" ];
```

See https://github.com/NixOS/nixpkgs/blob/8f3e1f807051e32d8c95cd12b9b421623850a34d/nixos/modules/services/web-servers/caddy/default.nix#L416
