From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ultraleap-hand-tracking: init
Date: Wed, 08 May 2024 15:49:23 +0000
Message-ID: <310138.rc1594260372@nixpkgs.nixlore.dev>
In-Reply-To: <310138.patch.450780cb341a@nixpkgs.nixlore.dev>
References: <310138@nixpkgs.nixlore.dev> <310138.patch.450780cb341a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310138#discussion_r1594260372
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ul/ultraleap-hand-tracking-service/package.nix b/pkgs/by-name/ul/ultraleap-hand-tracking-service/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    install -d $out/lib
> +    cp -Tr lib $out/lib
> +    cp -r usr/lib/ultraleap-hand-tracking-service $out/lib
> +    rm -r $out/lib/ultraleap-hand-tracking-service/cmake
> +
> +    install -d $out/share
> +    cp -Tr usr/share $out/share
> +

Missing udev rules:

```suggestion

    install -d $out/lib/udev/rules.d
    cp -Tr lib/udev/rules.d $out/lib/udev/rules.d

```
