From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iwmenu: init at 0.2.0
Date: Tue, 10 Jun 2025 11:10:55 +0000
Message-ID: <412301.rc2137616350@nixpkgs.nixlore.dev>
In-Reply-To: <412301.rc2137078752@nixpkgs.nixlore.dev>
References: <412301@nixpkgs.nixlore.dev> <412301.rc2137078752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412301#discussion_r2137616350
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/iw/iwmenu/package.nix b/pkgs/by-name/iw/iwmenu/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    hash = "sha256-F1w2Lp0/iXUHh0PXAZ/wD78C2uVtAcWlEKqBI5I/hnE=";
> +  };
> +
> +  cargoHash = "sha256-NjA8n11pOytXsotEQurYxDHPhwXG5vpdlyscmVUIzfA=";
> +
> +  buildInputs = [
> +    dbus
> +    iwd

Yeah, looks like not even linked against dbus:
```bash
> nix path-info -hS --recursive ./result
/nix/store/6hqzbvz50bm87hcj4qfn51gh7arxj8a6-gcc-14.2.1.20250322-libgcc 	 197.1K
/nix/store/yypqcvqhnv8y4zpicgxdigp3giq81gzb-libunistring-1.3           	   2.0M
/nix/store/6nkqdqzpa75514lhglgnjs5k4dklw4sb-libidn2-2.3.8              	   2.3M
/nix/store/za53jjhjl1xajv3y1zpjvr9mh4w0c1ay-xgcc-14.2.1.20250322-libgcc	 197.1K
/nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66              	  31.3M
/nix/store/7c0v0kbrrdc2cqgisi78jdqxn73n3401-gcc-14.2.1.20250322-lib    	  41.0M
/nix/store/jak2zw04jd38879if71v9saqj0wgf386-iwmenu-0.2.0               	  49.5M
```
So, with the package, we only want to keep actual linked dependencies, but no runtime dependencies?
How would we make sure the system has those deps installed?
