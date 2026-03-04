From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldap-manager: init at 1.1.4
Date: Wed, 04 Mar 2026 22:18:36 +0000
Message-ID: <425497.rc2886432080@nixpkgs.nixlore.dev>
In-Reply-To: <425497.patch.a4c3bce35b7f@nixpkgs.nixlore.dev>
References: <425497@nixpkgs.nixlore.dev> <425497.patch.a4c3bce35b7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425497#discussion_r2886432080
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ldap-manager/package.nix b/pkgs/by-name/ld/ldap-manager/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +  pnpm_10,
> +  templ,
> +  pnpmConfigHook,
> +  fetchPnpmDeps,
> +  versionCheckHook,
> +  nix-update-script,
> +}:
> +

```suggestion
let
  version = "1.1.4";
  
  src = fetchFromGitHub { ... };
  
  frontend = {
     ...
  };
in
buildGoModule (finalAttrs: {
  inherit version src;
  
  ...
})
```
I was thinking about this actually. Sorry for being unclear.
