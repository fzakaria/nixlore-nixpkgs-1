From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: fix merging of shared_preload_libraries option
Date: Mon, 10 Mar 2025 17:25:42 +0000
Message-ID: <388754.rc1987729674@nixpkgs.nixlore.dev>
In-Reply-To: <388754.patch.8bf1e138bc2a@nixpkgs.nixlore.dev>
References: <388754@nixpkgs.nixlore.dev> <388754.patch.8bf1e138bc2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388754#discussion_r1987729674
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -439,7 +439,7 @@ in
>              ]);
>              options = {
>                shared_preload_libraries = mkOption {
> -                type = nullOr (coercedTo (listOf str) (concatStringsSep ", ") str);
> +                type = nullOr (coercedTo (listOf str) (concatStringsSep ",") commas);

I tried changing the type but didn't remove the extra space. Let me test that and get back to you!
