From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] devmode: refactor, modernize
Date: Mon, 16 Jun 2025 18:32:51 +0000
Message-ID: <409766.rc2150614661@nixpkgs.nixlore.dev>
In-Reply-To: <409766.rc2150062957@nixpkgs.nixlore.dev>
References: <409766@nixpkgs.nixlore.dev> <409766.rc2150062957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409766#discussion_r2150614661
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/devmode/package.nix b/pkgs/by-name/de/devmode/package.nix
> @@ -1,123 +1,122 @@
> [...]
> -  server = writeShellScriptBin "server" ''
> -    set -euxo pipefail
> +  # https://crates.io/crates/live-server
> +  server = writeShellApplication {
> +    name = "server";
> +    runtimeInputs = [ live-server ];
> +    text = ''
> +      set -euxo pipefail

No, -x won't really help users. Likely I simply forgot to remove it last time after debugging.
