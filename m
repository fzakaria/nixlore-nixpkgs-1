From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent-cli: init at v1.8.24285.1
Date: Thu, 30 Jan 2025 10:18:36 +0000
Message-ID: <376403.rc1935355792@nixpkgs.nixlore.dev>
In-Reply-To: <376403.patch.da4b0d1e4410@nixpkgs.nixlore.dev>
References: <376403@nixpkgs.nixlore.dev> <376403.patch.da4b0d1e4410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376403#discussion_r1935355792
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qb/qbittorrent-cli/package.nix b/pkgs/by-name/qb/qbittorrent-cli/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  meta = {
> +    description = "Command line interface for qBittorrent";
> +    homepage = "https://github.com/fedarovich/qbittorrent-cli";
> +    changelog = "https://github.com/fedarovich/qbittorrent-cli/releases/tag/v${version}";
> +    license = with lib.licenses; [
> +      mit
> +    ];
> +    platforms = lib.platforms.unix;

```suggestion
    platforms = lib.platforms.unix;
    badPlatforms = [
      # error NETSDK1084: There is no application host available for the specified RuntimeIdentifier 'osx-arm64'
      "aarch64-darwin"
    ];
```
Sure, let's do this.
