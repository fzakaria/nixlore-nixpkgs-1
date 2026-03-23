From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foldit: init at 52
Date: Mon, 23 Mar 2026 03:33:44 +0000
Message-ID: <390321.rc2972666142@nixpkgs.nixlore.dev>
In-Reply-To: <390321.rc2971883497@nixpkgs.nixlore.dev>
References: <390321@nixpkgs.nixlore.dev> <390321.rc2971883497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390321#discussion_r2972666142
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foldit/package.nix b/pkgs/by-name/fo/foldit/package.nix
> @@ -0,0 +1,202 @@
> [...]
> +
> +  stdenv = stdenvNoCC;
> +
> +  hotUpdates = (lib.importJSON ./hot-updates.json).${stdenv.hostPlatform.system} or { };
> +  versions = hotUpdates.versions or { };
> +  version = builtins.toString versions.release_id or 0;
> +  components = versions.components;
> +  componentHashes = hotUpdates.hashes;

Alright. I think the correct way is to have `hotUpdates` with `or { }`, but `version` and `componentHashes` with `or throw`. I am marking the conversation as resolved.
