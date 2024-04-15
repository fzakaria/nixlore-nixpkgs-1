From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nist-feed: init at 0-unstable-2024-01-20
Date: Mon, 15 Apr 2024 13:52:07 +0000
Message-ID: <284812.rc1565837439@nixpkgs.nixlore.dev>
In-Reply-To: <284812.patch.cbd62b535de5@nixpkgs.nixlore.dev>
References: <284812@nixpkgs.nixlore.dev> <284812.patch.cbd62b535de5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284812#discussion_r1565837439
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nist-feed.nix b/nixos/modules/programs/nist-feed.nix
> @@ -0,0 +1,54 @@
> [...]
> +  options = {
> +    programs.nist-feed = {
> +      enable = mkEnableOption (mdDoc "NIST Feed, which notifies you about the newest published CVEs");
> +      package = mkPackageOption pkgs "nist-feed" { };
> +      extraArgs = mkOption {
> +        type = with types; listOf str;
> +        default = [ "-l" "-s" "CRITICAL" ];
> +        description = mdDoc ''

```suggestion
        description = ''
```
`lib.mdDoc` is no longer present in nixpkgs; please remove all usages.
