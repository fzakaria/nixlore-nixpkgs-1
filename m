From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] technitium-dns-server: fix inaccessible state directory
Date: Fri, 22 Aug 2025 22:19:43 +0000
Message-ID: <383225.rc2294853014@nixpkgs.nixlore.dev>
In-Reply-To: <383225.patch.b846984e7cec@nixpkgs.nixlore.dev>
References: <383225@nixpkgs.nixlore.dev> <383225.patch.b846984e7cec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383225#discussion_r2294853014
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/technitium-dns-server.nix b/nixos/tests/technitium-dns-server.nix
> @@ -6,6 +6,8 @@
>      machine =
>        { pkgs, ... }:
>        {
> +        systemd.services.technitium-dns-server.serviceConfig.Restart = lib.mkForce "no";

I also added this because the test currently takes ages to fail.
