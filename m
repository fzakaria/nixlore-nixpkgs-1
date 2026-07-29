From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pve-tool: init at 0.1.2
Date: Wed, 29 Jul 2026 14:30:10 +0000
Message-ID: <415563.rc3675227784@nixpkgs.nixlore.dev>
In-Reply-To: <415563.patch.37e52ed95ea1@nixpkgs.nixlore.dev>
References: <415563@nixpkgs.nixlore.dev> <415563.patch.37e52ed95ea1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415563#discussion_r3675227784
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pv/pve-tool/package.nix b/pkgs/by-name/pv/pve-tool/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    repo = "pve-tool";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-GorEZTTHUta5Q4OLVVhf8nsHwRXygcV4SL0fmUVlZIg=";
> +  };
> +
> +  cargoHash = "sha256-OXwkrNTdsbZWLnbF5G91vwVX/vv1l1WUobRzA8Oen8Y=";
> +
> +  __structuredAttrs = true;

```suggestion
  version = "0.1.2";
  __structuredAttrs = true;

  src = fetchFromGitHub {
    owner = "liberodark";
    repo = "pve-tool";
    tag = "v${finalAttrs.version}";
    hash = "sha256-GorEZTTHUta5Q4OLVVhf8nsHwRXygcV4SL0fmUVlZIg=";
  };

  cargoHash = "sha256-OXwkrNTdsbZWLnbF5G91vwVX/vv1l1WUobRzA8Oen8Y=";
```
