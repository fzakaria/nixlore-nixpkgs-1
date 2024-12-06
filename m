From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linkding: init at 1.36.0
Date: Fri, 06 Dec 2024 08:15:50 +0000
Message-ID: <341963.rc1872792480@nixpkgs.nixlore.dev>
In-Reply-To: <341963.patch.ab7e027b6ef1@nixpkgs.nixlore.dev>
References: <341963@nixpkgs.nixlore.dev> <341963.patch.ab7e027b6ef1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341963#discussion_r1872792480
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/linkding.nix b/nixos/modules/services/web-apps/linkding.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +    enable = lib.mkEnableOption "linkding service";
> +
> +    package = lib.mkPackageOption pkgs "linkding" { };
> +
> +    port = lib.mkOption {
> +      default = 9090;
> +      description = "Port on which linkding will listen for connections.";

I think a host option would also be useful. Values could for example be "127.0.0.1" (only available on localhost), "0.0.0.0" (available elsewhere)
