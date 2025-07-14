From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsign: init at 7.2
Date: Mon, 14 Jul 2025 06:53:16 +0000
Message-ID: <424990.rc2203986194@nixpkgs.nixlore.dev>
In-Reply-To: <424990.patch.a9c1dfc9d387@nixpkgs.nixlore.dev>
References: <424990@nixpkgs.nixlore.dev> <424990.patch.a9c1dfc9d387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424990#discussion_r2203986194
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/jsign/package.nix b/pkgs/by-name/js/jsign/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    makeWrapper ${jre}/bin/java $out/bin/jsign \
> +      --prefix LD_LIBRARY_PATH : ${
> +        lib.makeLibraryPath [
> +          yubico-piv-tool
> +          opensc
> +        ]
> +      } \
> +      --add-flags "-Dsun.security.smartcardio.library=${lib.getLib pcsclite.lib}/lib/libpcsclite.so.1 -jar $out/share/jsign.jar"

```suggestion
      --add-flags "-Dsun.security.smartcardio.library=${lib.getLib pcsclite}/lib/libpcsclite.so.1 -jar $out/share/jsign.jar"
```
That attr should've been removed
