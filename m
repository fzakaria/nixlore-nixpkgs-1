From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libndctl: 71.1 -> 79
Date: Thu, 22 Aug 2024 11:46:45 +0000
Message-ID: <322392.rc1726903584@nixpkgs.nixlore.dev>
In-Reply-To: <322392.patch.71299db32fa0@nixpkgs.nixlore.dev>
References: <322392@nixpkgs.nixlore.dev> <322392.patch.71299db32fa0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322392#discussion_r1726903584
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libndctl/default.nix b/pkgs/development/libraries/libndctl/default.nix
> @@ -1,50 +1,50 @@
> [...]
> +  mesonFlags = [
> +    (lib.mesonOption "rootprefix" "${placeholder "out"}")
> +    (lib.mesonOption "sysconfdir" "${placeholder "out"}/etc/ndctl.conf.d")
> +    (lib.mesonEnable "libtracefs" false)
> +    # Use asciidoctor due to xmlto errors
> +    (lib.mesonEnable "asciidoctor" true)
> +    (lib.mesonEnable "systemd" false)
> +    (lib.mesonOption "iniparserdir" "${iniparser}")

```suggestion
    (lib.mesonOption "iniparserdir" iniparser)
```
