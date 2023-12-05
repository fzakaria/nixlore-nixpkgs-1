From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nh: init at 3.4.12
Date: Tue, 05 Dec 2023 18:35:41 +0000
Message-ID: <272255.rc1416126756@nixpkgs.nixlore.dev>
In-Reply-To: <272255.patch.b62d471f62a2@nixpkgs.nixlore.dev>
References: <272255@nixpkgs.nixlore.dev> <272255.patch.b62d471f62a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272255#discussion_r1416126756
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nh/nh/package.nix b/pkgs/by-name/nh/nh/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/nh \
> +      --prefix PATH : ${lib.makeBinPath runtimeDeps} \
> +      ${lib.optionalString use-nom "--set-default NH_NOM 1"}
> +  '';
> +
> +  cargoHash = "sha256-1JcHgfwM3Gv7amyxGkwBI4sgWVlq4z02Pv6EkX/I4W0=";

```suggestion
  cargoHash = "sha256-Ul4DM8WmKvKG32zBXzpdzHZknpTQAVvrxFcEd/C1buA=";
```

Can you please make it a habbit to always reset all hashes when doing small changes to the `src`? Even if you *think* that they might not cause any changes, please always do!
FODs already realized can be nastly…
