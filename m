From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Thu, 24 Jul 2025 07:43:16 +0000
Message-ID: <416148.rc2227701171@nixpkgs.nixlore.dev>
In-Reply-To: <416148.patch.35a25c4bd2a3@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.patch.35a25c4bd2a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2227701171
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -0,0 +1,529 @@
> [...]
> +          };
> +          services = {
> +            next-service.loadBalancer.servers = [
> +              { url = "http://localhost:${toString finalSettings.server.next_port}"; }
> +            ]; # Next.js server
> +            api-service.loadBalancer.servers = [
> +              { url = "http://localhost:${toString finalSettings.server.external_port}"; }
> +            ]; # API/WebSocket server

```suggestion
            # Next.js server
            next-service.loadBalancer.servers = [
              { url = "http://localhost:${toString finalSettings.server.next_port}"; }
            ];
            # API/WebSocket server
            api-service.loadBalancer.servers = [
              { url = "http://localhost:${toString finalSettings.server.external_port}"; }
            ];
```
Feels like the comments were placed incorrectly by `nixfmt`?
