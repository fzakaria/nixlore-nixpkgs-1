From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] go-sendxmpp: init at 0.14.1
Date: Sun, 29 Jun 2025 09:41:25 +0000
Message-ID: <420727.rc2173682098@nixpkgs.nixlore.dev>
In-Reply-To: <420727.patch.3676048fb8c1@nixpkgs.nixlore.dev>
References: <420727@nixpkgs.nixlore.dev> <420727.patch.3676048fb8c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420727#discussion_r2173682098
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/xmpp/go-sendxmpp-listen.nix b/nixos/tests/xmpp/go-sendxmpp-listen.nix
> @@ -0,0 +1,22 @@
> [...]
> +  systemd.services.go-sendxmpp-listen = {
> +    after = [ "network-online.target" ];
> +    requires = [ "network-online.target" ];
> +    wantedBy = [ "multi-user.target" ];
> +
> +    serviceConfig = {
> +      ExecStart = ''
> +        ${pkgs.go-sendxmpp}/bin/go-sendxmpp --username azurediamond@example.com --password hunter2 --listen

`${pkgs.go-sendxmpp}/bin/go-sendxmp` seems generally preferred as `${lib.getExe pkgs.go-sendxmpp}`
