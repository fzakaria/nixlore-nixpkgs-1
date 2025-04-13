From: "pta2002" <pta2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cross-seed: add 'useGenConfigDefaults'
Date: Sun, 13 Apr 2025 19:20:11 +0000
Message-ID: <398420.rc2041191427@nixpkgs.nixlore.dev>
In-Reply-To: <398420.patch.9cc26fef84b2@nixpkgs.nixlore.dev>
References: <398420@nixpkgs.nixlore.dev> <398420.patch.9cc26fef84b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398420#discussion_r2041191427
X-GitHub-Login: pta2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/cross-seed.nix b/nixos/modules/services/torrent/cross-seed.nix
> @@ -40,6 +49,16 @@ in
>        description = "Cross-seed config directory";
>      };
>  
> +    useGenConfigDefaults = mkEnableOption "" // {

I'd use mk option here instead of mkEnableOption just so it's a bit cleaner.

Other than that, I'd add that other settings will override these, and that it won't merge recursively.
