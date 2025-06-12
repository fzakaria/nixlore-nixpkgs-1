From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcpc: 20070122 -> 0.52.1
Date: Thu, 12 Jun 2025 12:49:55 +0000
Message-ID: <415347.rc2142656943@nixpkgs.nixlore.dev>
In-Reply-To: <415347.patch.82e60e51ddf6@nixpkgs.nixlore.dev>
References: <415347@nixpkgs.nixlore.dev> <415347.patch.82e60e51ddf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415347#discussion_r2142656943
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xc/xcpc/package.nix b/pkgs/by-name/xc/xcpc/package.nix
> @@ -1,39 +1,36 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "mirror://sourceforge/xcpc/${pname}-${version}.tar.gz";
> -    sha256 = "0hxsbhmyzyyrlidgg0q8izw55q0z40xrynw5a1c3frdnihj9jf7n";
> +  src = fetchFromGitHub {
> +    owner = "ponceto";
> +    repo = "xcpc-emulator";
> +    rev = "${pname}-${version}";

Using `pname` is a footgun when overridding

```suggestion
    rev = "xcpc-${version}";
```
