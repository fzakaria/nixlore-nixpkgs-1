From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Uppaal: init at 5.0.0
Date: Mon, 30 Sep 2024 22:26:54 +0000
Message-ID: <345571.rc1781851788@nixpkgs.nixlore.dev>
In-Reply-To: <345571.patch.4e0b430f1465@nixpkgs.nixlore.dev>
References: <345571@nixpkgs.nixlore.dev> <345571.patch.4e0b430f1465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345571#discussion_r1781851788
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/uppaal/package.nix b/pkgs/by-name/up/uppaal/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "uppaal";
> +  version = "5.0";
> +  subversion = "0";
> +  platform = "linux64";
> +
> +  src = fetchzip {
> +    url = "https://download.${pname}.org/${pname}-${version}/${pname}-${version}.${subversion}/${pname}-${version}.${subversion}-${platform}.zip";

While I get the feeling of wanting to make things as dynamic as possible, try to avoid using `pname` for things that happen to be the same literal as the package name but isn't logically related to it.

```suggestion
    url = "https://download.uppaal.org/uppaal-${version}/uppaal-${version}.${subversion}/uppaal-${version}.${subversion}-${platform}.zip";
```
