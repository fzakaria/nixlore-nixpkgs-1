From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] render50: init at 9.2.7
Date: Thu, 29 May 2025 18:22:18 +0000
Message-ID: <411292.rc2114511573@nixpkgs.nixlore.dev>
In-Reply-To: <411292.patch.f81f12278b46@nixpkgs.nixlore.dev>
References: <411292@nixpkgs.nixlore.dev> <411292.patch.f81f12278b46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411292#discussion_r2114511573
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/render50/package.nix b/pkgs/by-name/re/render50/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  meta = {
> +    description = "Generate syntax-highlighted PDFs of source code";
> +    homepage = "https://cs50.readthedocs.io/render50/";
> +    downloadPage = "https://github.com/cs50/render50";
> +    changelog = "https://github.com/cs50/render50/releases/tag/v${version}";
> +    license = lib.licenses.gpl3Only;
> +    platforms = lib.platforms.unix;
> +    broken = stdenv.hostPlatform.isDarwin; # weasyprint is currently borked on Darwin, causing this downstream failure

```suggestion
    badPlatforms = [
      # weasyprint is currently borked on Darwin, causing this downstream failure
      lib.systems.inspect.patterns.isDarwin
    ];
```
Nit. But why not directly disabling `weasyprint` on darwin then?
