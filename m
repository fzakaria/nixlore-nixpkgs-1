From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtsls: init at 0.2.6
Date: Sat, 02 Nov 2024 13:32:52 +0000
Message-ID: <347284.rc1826570043@nixpkgs.nixlore.dev>
In-Reply-To: <347284.patch.3ff18d4c4bb9@nixpkgs.nixlore.dev>
References: <347284@nixpkgs.nixlore.dev> <347284.patch.3ff18d4c4bb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347284#discussion_r1826570043
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vt/vtsls/package.nix b/pkgs/by-name/vt/vtsls/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +    mkdir -p $out/{bin,lib/vtsls-language-server}
> +    cp -r {packages,node_modules} $out/lib/vtsls-language-server
> +    ln -s $out/lib/vtsls-language-server/packages/server/bin/vtsls.js $out/bin/vtsls
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

It would be nice to get rid of this.

```suggestion
  meta = {
```
