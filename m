From: "kolaente" <kolaente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vikunja: 0.22.1 -> 0.23.0
Date: Mon, 19 Feb 2024 22:04:40 +0000
Message-ID: <289961.rc1495046270@nixpkgs.nixlore.dev>
In-Reply-To: <289961.patch.47b7eb8fd946@nixpkgs.nixlore.dev>
References: <289961@nixpkgs.nixlore.dev> <289961.patch.47b7eb8fd946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289961#discussion_r1495046270
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/vikunja.nix b/nixos/modules/services/web-apps/vikunja.nix
> @@ -124,10 +123,6 @@ in {
>      services.nginx.virtualHosts."${cfg.frontendHostname}" = mkIf cfg.setupNginx {

Since Vikunja now bundles the frontend with the api, is there any reason to keep the nginx config?

IMHO, people who want to expose Vikunja under a domain or want otherwise customize their hosting experience (which would be a reason to keep nginx) probably have a reverse proxy of sorts set up on their system already and want to integrate with that instead.
