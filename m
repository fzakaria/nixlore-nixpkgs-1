From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foldit: init at 52
Date: Sun, 22 Mar 2026 18:27:25 +0000
Message-ID: <390321.rc2971883497@nixpkgs.nixlore.dev>
In-Reply-To: <390321.patch.d2138d195578@nixpkgs.nixlore.dev>
References: <390321@nixpkgs.nixlore.dev> <390321.patch.d2138d195578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390321#discussion_r2971883497
X-GitHub-Login: SuperSandro2000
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

```suggestion
  versions = hotUpdates.versions or (throw "Unsupported system ${stdenv.hostPlatform.system}");
  version = builtins.toString versions.release_id or 0;
  components = versions.components;
  componentHashes = hotUpdates.hashes or (throw "Unsupported system ${stdenv.hostPlatform.system}");
```
