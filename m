From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: set up sandboxing
Date: Sun, 29 Sep 2024 13:49:29 +0000
Message-ID: <344925.rc1780050161@nixpkgs.nixlore.dev>
In-Reply-To: <344925.rc1779449291@nixpkgs.nixlore.dev>
References: <344925@nixpkgs.nixlore.dev> <344925.rc1779449291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344925#discussion_r1780050161
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -622,6 +622,41 @@ in
> [...]
> +            RestrictRealtime = true;
> +            RestrictSUIDSGID = true;
> +            SystemCallArchitectures = "native";
> +            SystemCallFilter = [
> +              "@system-service"
> +              "~@privileged @resources"
> +            ];
> +            UMask = "0077";

It is already tied to that in the latest changeset. The executable bit is for directory access.
