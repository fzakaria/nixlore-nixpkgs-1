From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sofa: init at 24.12.00
Date: Wed, 09 Apr 2025 08:26:14 +0000
Message-ID: <389547.rc2034776729@nixpkgs.nixlore.dev>
In-Reply-To: <389547.patch.e971bd884c87@nixpkgs.nixlore.dev>
References: <389547@nixpkgs.nixlore.dev> <389547.patch.e971bd884c87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389547#discussion_r2034776729
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sofa/package.nix b/pkgs/by-name/so/sofa/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +      $out/plugins/SceneChecking/lib/libSceneChecking.${finalAttrs.version}.dylib \
> +      $out/bin/.runSofa-${finalAttrs.version}-wrapped
> +  '';
> +
> +  meta = {
> +    description = "Real-time multi-physics simulation with an emphasis on medical simulation";
> +    homepage = "https://github.com/sofa-framework/sofa/";
> +    changelog = "https://github.com/sofa-framework/sofa/blob/${finalAttrs.src.tag}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/sofa-framework/sofa/blob/v${finalAttrs.version}/CHANGELOG.md";
```
Less prone to breaking when overriding `src`.
