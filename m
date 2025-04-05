From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests: init cosmic modules
Date: Sat, 05 Apr 2025 23:25:12 +0000
Message-ID: <396131.rc2029992217@nixpkgs.nixlore.dev>
In-Reply-To: <396131.patch.c90ef8225737@nixpkgs.nixlore.dev>
References: <396131@nixpkgs.nixlore.dev> <396131.patch.c90ef8225737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396131#discussion_r2029992217
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/cosmic/autologin.nix b/nixos/tests/cosmic/autologin.nix
> @@ -0,0 +1,60 @@
> [...]
> +          #gui_apps_to_launch['cosmic-edit'] = 'com.system76.CosmicEdit' # `cosmic-edit` crashes, disable temporarily
> +          gui_apps_to_launch['cosmic-files'] = 'com.system76.CosmicFiles'
> +          gui_apps_to_launch['cosmic-player'] = 'com.system76.CosmicPlayer'
> +          gui_apps_to_launch['cosmic-settings'] = 'com.system76.CosmicSettings'
> +          gui_apps_to_launch['cosmic-store'] = 'com.system76.CosmicStore'
> +          gui_apps_to_launch['cosmic-term'] = 'com.system76.CosmicTerm'
> +
> +          for gui_app in gui_apps_to_launch:

```suggestion
          for app_name, app_id in gui_apps_to_launch.items():
```
Minor cosmetic suggestion.
