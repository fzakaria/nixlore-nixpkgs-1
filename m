From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding crab hole
Date: Tue, 26 Nov 2024 18:19:00 +0000
Message-ID: <341598.rc1859040826@nixpkgs.nixlore.dev>
In-Reply-To: <341598.patch.bd4a6b9aaec4@nixpkgs.nixlore.dev>
References: <341598@nixpkgs.nixlore.dev> <341598.patch.bd4a6b9aaec4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341598#discussion_r1859040826
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/crab-hole.nix b/nixos/modules/services/networking/crab-hole.nix
> @@ -0,0 +1,230 @@
> [...]
> +          options = {
> +            blocklist = {
> +              include_subdomains = lib.mkEnableOption "Include Subdomains";
> +              lists = lib.mkOption {
> +                type = lib.types.listOf (lib.types.either lib.types.str lib.types.path);
> +                default = [ ];
> +                description = "List of blocklists. If files are added via url, make sure the service has access to them!";
> +                apply = x: (lib.lists.forEach x (v: if builtins.isPath v then ("file://${v}") else v));

If you have a repeated type like this then it's probably a good idea to make it DRY

(Also, using `builtins.map` here would be better since you can do an eta-reduction)

```suggestion
                apply = map (v: if builtins.isPath v then "file://${v}" else v);
```
