From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerouting: init at 2.1.0
Date: Wed, 08 Jan 2025 13:52:19 +0000
Message-ID: <371943.rc1907218569@nixpkgs.nixlore.dev>
In-Reply-To: <371943.patch.c344ec670a3e@nixpkgs.nixlore.dev>
References: <371943@nixpkgs.nixlore.dev> <371943.patch.c344ec670a3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371943#discussion_r1907218569
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freerouting/package.nix b/pkgs/by-name/fr/freerouting/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  __darwinAllowLocalNetworking = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/{bin,share/freerouting}
> +    cp build/libs/freerouting-executable.jar $out/share/freerouting
> +
> +    makeWrapper ${jre}/bin/java $out/bin/freerouting \

```suggestion
    makeWrapper ${lib.getExe jre} $out/bin/freerouting \
```
