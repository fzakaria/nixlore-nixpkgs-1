From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] music-assistant: init at 2.0.7
Date: Tue, 21 May 2024 15:27:00 +0000
Message-ID: <311927.rc1608529660@nixpkgs.nixlore.dev>
In-Reply-To: <311927.patch.76442766ea8f@nixpkgs.nixlore.dev>
References: <311927@nixpkgs.nixlore.dev> <311927.patch.76442766ea8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311927#discussion_r1608529660
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/music-assistant.nix b/nixos/modules/services/audio/music-assistant.nix
> @@ -0,0 +1,113 @@
> [...]
> +  options.services.music-assistant = {
> +    enable = mkEnableOption "Music Assistant";
> +
> +    package = mkPackageOption pkgs "music-assistant" { };
> +
> +    extraOptions = mkOption {
> +      type = listOf str;
> +      default = [];

We probably want to pass by default --config to not write the data into /var/lib/music-assistant/.musicassistant

```suggestion
      default = [ "--config" "/var/lib/music-assistant" ];
```
