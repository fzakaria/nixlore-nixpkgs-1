From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/encrypted-dns-server: init
Date: Wed, 04 Jun 2025 19:32:26 +0000
Message-ID: <411530.rc2127297148@nixpkgs.nixlore.dev>
In-Reply-To: <411530.rc2121799314@nixpkgs.nixlore.dev>
References: <411530@nixpkgs.nixlore.dev> <411530.rc2121799314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411530#discussion_r2127297148
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/encrypted-dns-server.nix b/nixos/tests/encrypted-dns-server.nix
> @@ -0,0 +1,35 @@
> [...]
> +        services.encrypted-dns-server = {
> +          enable = true;
> +          settings = {
> +            state_file = "/var/lib/encrypted-dns-server/encrypted-dns.state";
> +            listen_addrs = [
> +              {
> +                local = "127.0.0.1:${toString dnscryptServicePort}";
> +                external = "127.0.0.1:${toString dnscryptServicePort}";

nvm, this is not `external_addr`. `external` should be the same as `local`
