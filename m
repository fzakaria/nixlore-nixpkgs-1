From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cynthion: build FPGA bitstreams
Date: Fri, 27 Jun 2025 02:37:25 +0000
Message-ID: <418303.rc2170601061@nixpkgs.nixlore.dev>
In-Reply-To: <418303.patch.a66b7e878002@nixpkgs.nixlore.dev>
References: <418303@nixpkgs.nixlore.dev> <418303.patch.a66b7e878002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418303#discussion_r2170601061
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cynthion/build-gateware.sh b/pkgs/development/python-modules/cynthion/build-gateware.sh
> @@ -0,0 +1,62 @@
> [...]
> +_buildGatewareHook() {
> +    echo "Building gateware"
> +    # find site-packages
> +    echo "site_packages" "$out/@pythonSitePackages@"
> +
> +    # generate the list of platforms
> +    local -a luna_platforms
> +    mapfile -t luna_platforms < <(python <<EOS

```suggestion
    mapfile -t luna_platforms < <(python <<"EOS"
```
