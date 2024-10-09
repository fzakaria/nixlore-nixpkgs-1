From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] double-entry-generator: init at 2.7.1
Date: Wed, 09 Oct 2024 23:08:52 +0000
Message-ID: <347402.rc1794357585@nixpkgs.nixlore.dev>
In-Reply-To: <347402.patch.d1adcbf662b2@nixpkgs.nixlore.dev>
References: <347402@nixpkgs.nixlore.dev> <347402.patch.d1adcbf662b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347402#discussion_r1794357585
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/double-entry-generator/package.nix b/pkgs/by-name/do/double-entry-generator/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  vendorHash = "sha256-Xedva9oGteOnv3rP4Wo3sOHIPyuy2TYwkZV2BAuxY4M=";
> +
> +  postInstall = ''
> +    rm $out/bin/hack
> +  '';
> +
> +  meta = with lib; {

```suggestion
  passthru.updateScript = nix-update-script { };

  meta = with lib; {
```

Adding an update script makes @r-ryantm create update PRs for you and ping you to test, verify and even merge.
