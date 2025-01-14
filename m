From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pleroma: 2.7.0 -> 2.8.0
Date: Tue, 14 Jan 2025 15:02:20 +0000
Message-ID: <372324.rc1914986107@nixpkgs.nixlore.dev>
In-Reply-To: <372324.rc1914867927@nixpkgs.nixlore.dev>
References: <372324@nixpkgs.nixlore.dev> <372324.rc1914867927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372324#discussion_r1914986107
X-GitHub-Login: picnoir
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

Hmm.

Updated the PR to rebuild this branch applying the patch on top of upstream phoenix.

PTAL
