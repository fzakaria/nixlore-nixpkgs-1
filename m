From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flood: init
Date: Mon, 04 Dec 2023 10:55:18 +0000
Message-ID: <269726.rc1413702620@nixpkgs.nixlore.dev>
In-Reply-To: <269726.patch.aff5b3aa1a95@nixpkgs.nixlore.dev>
References: <269726@nixpkgs.nixlore.dev> <269726.patch.aff5b3aa1a95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269726#discussion_r1413702620
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/flood.nix b/nixos/modules/services/torrent/flood.nix
> @@ -0,0 +1,248 @@
> [...]
> +        ++ authOpts
> +        ++ map (x: "--allowedpath ${toString x}") cfg.allowedPaths;
> +      in
> +      {
> +        after = [ "network.target" ];
> +        description = "Flood Daemon";
> +        wantedBy = [ "multi-user.target" ];
> +        serviceConfig = {

Needs more hardening. You can use my [module](https://git.azahi.cc/nixfiles/tree/modules/nixos/rtorrent.nix#n257) as a reference.
