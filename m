From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] globalprotect-openconnect_2: init at 2.3.9
Date: Tue, 29 Oct 2024 11:59:28 +0000
Message-ID: <350777.rc1820659905@nixpkgs.nixlore.dev>
In-Reply-To: <350777.patch.cf460b6c4e9f@nixpkgs.nixlore.dev>
References: <350777@nixpkgs.nixlore.dev> <350777.patch.cf460b6c4e9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350777#discussion_r1820659905
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/globalprotect-openconnect_2/package.nix b/pkgs/by-name/gl/globalprotect-openconnect_2/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +  cargoHash = "sha256-cdhhBUQASrnfjeJxkwx39vr/KHeQlBh0wMvw+Q7EK98=";
> +
> +  postPatch =
> +    let
> +      replacements = lib.attrsets.filterAttrs (_: v: v != null) {
> +        "/usr/bin/gpclient" = "$out/bin/gpclient";
> +        "/usr/bin/gpservice" = "$out/bin/gpservice";
> +        "/usr/bin/gpgui-helper" = "$out/bin/gpgui-helper";

`nix-build -A pkgs.globalprotect-openconnect_2_withGui` fails here for me with:

```
       > substituteStream() in derivation globalprotect-openconnect-2.3.7: ERROR: pattern /usr/bin/gpgui-helper doesn't match anything in file 'crates/gpapi/src/lib.rs'
```
