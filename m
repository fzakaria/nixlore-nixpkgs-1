From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unix-privesc-check: init at 1.4
Date: Sat, 10 Feb 2024 13:28:54 +0000
Message-ID: <287629.rc1485109956@nixpkgs.nixlore.dev>
In-Reply-To: <287629.patch.41cce513ff13@nixpkgs.nixlore.dev>
References: <287629@nixpkgs.nixlore.dev> <287629.patch.41cce513ff13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287629#discussion_r1485109956
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unix-privesc-check/package.nix b/pkgs/by-name/un/unix-privesc-check/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "unix-privesc-check";
> +  version = "1.4";
> +
> +  src = fetchurl {
> +    url = "http://pentestmonkey.net/tools/unix-privesc-check/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";

```suggestion
    url = "https://pentestmonkey.net/tools/unix-privesc-check/unix-privesc-check-${finalAttrs.version}.tar.gz";
```
this should not use finalAttrs.pname as a change in pname would bery likely break the URL
