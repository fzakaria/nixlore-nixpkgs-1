From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gysmo: init at 0.2.0
Date: Wed, 07 May 2025 14:15:10 +0000
Message-ID: <404903.rc2077738618@nixpkgs.nixlore.dev>
In-Reply-To: <404903.patch.040fc645af37@nixpkgs.nixlore.dev>
References: <404903@nixpkgs.nixlore.dev> <404903.patch.040fc645af37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404903#discussion_r2077738618
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gy/gysmo/package.nix b/pkgs/by-name/gy/gysmo/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    cp gysmo $out/bin/
> +
> +    cp -r src/ascii $out/
> +    cp -r src/config $out/
> +  '';
> +
> +  meta = with lib; {
> +    description = "A tool to display system information with a focus on customization and aesthetics";

```suggestion
    description = "Display system information with a focus on customization and aesthetics";
    changelog = "https://github.com/grosheth/gysmo/blob/v${version}/CHANGELOG.md"
```

In nixpkgs, package descriptions are expected not to start with definite (“The”) or indefinite (“A”/“An”) article. See https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes

And, please add `meta.platforms`
