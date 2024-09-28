From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: set up sandboxing
Date: Sat, 28 Sep 2024 09:07:48 +0000
Message-ID: <344925.rc1779449291@nixpkgs.nixlore.dev>
In-Reply-To: <344925.patch.0f1e2a1cd804@nixpkgs.nixlore.dev>
References: <344925@nixpkgs.nixlore.dev> <344925.patch.0f1e2a1cd804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344925#discussion_r1779449291
X-GitHub-Login: felixsinger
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

I would use 137 here. I don't think it's a problem when the postgres group has read access.
