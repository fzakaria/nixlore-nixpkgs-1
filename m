From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pleroma: 2.7.0 -> 2.8.0
Date: Tue, 14 Jan 2025 14:38:17 +0000
Message-ID: <372324.rc1914936467@nixpkgs.nixlore.dev>
In-Reply-To: <372324.rc1914867927@nixpkgs.nixlore.dev>
References: <372324@nixpkgs.nixlore.dev> <372324.rc1914867927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372324#discussion_r1914936467
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pleroma/default.nix b/pkgs/servers/pleroma/default.nix
> @@ -18,21 +18,43 @@
> [...]
>      overrides = final: prev: {
> +      phoenix = beamPackages.buildMix {
> +        name = "phoenix";
> +        version = "v1.7.14-websocket-headers";
> +        src = fetchFromGitHub {
> +          owner = "feld";
> +          repo = "phoenix";
> +          rev = "v1.7.14-websocket-headers";

In fact this reveals that the "tag" is really a branch. (It will fail if you don't have it cached.)

So it would be better to add the relevant commit to patches. Or specify the full commit as rev.
