From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bento: init at 1.4.1
Date: Wed, 29 Jan 2025 15:51:36 +0000
Message-ID: <376799.rc1934143396@nixpkgs.nixlore.dev>
In-Reply-To: <376799.patch.d0d0c1a2ed4a@nixpkgs.nixlore.dev>
References: <376799@nixpkgs.nixlore.dev> <376799.patch.d0d0c1a2ed4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376799#discussion_r1934143396
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bento/package.nix b/pkgs/by-name/be/bento/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  meta = {
> +    description = "High performance and resilient stream processor";
> +    homepage = "https://warpstreamlabs.github.io/bento/";
> +    changelog = "https://github.com/warpstreamlabs/bento/releases/tag/v${version}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ genga898 ];
> +    mainProgram = "bento";
> +    broken = stdenv.hostPlatform.isDarwin;

```suggestion
    badPlatforms = [
      # <INSERT REASON OF FAILURE>
      lib.systems.inspect.patterns.isDarwin
    ];
```
