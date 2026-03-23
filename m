From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foldit: init at 52
Date: Mon, 23 Mar 2026 01:41:34 +0000
Message-ID: <390321.rc2972460470@nixpkgs.nixlore.dev>
In-Reply-To: <390321.rc2971883497@nixpkgs.nixlore.dev>
References: <390321@nixpkgs.nixlore.dev> <390321.rc2971883497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390321#discussion_r2972460470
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

```
       error: attribute 'aarch64-linux' missing
       at /home/runner/work/nixpkgs/nixpkgs/nixpkgs/untrusted/pkgs/by-name/fo/foldit/package.nix:41:16:
           40|
           41|   hotUpdates = (lib.importJSON ./hot-updates.json).${stdenv.hostPlatform.system};
             |                ^
           42|   versions = hotUpdates.versions or (throw "Unsupported system ${stdenv.hostPlatform.system}");
```
