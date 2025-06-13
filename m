From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickshell: init at 0.1.0
Date: Fri, 13 Jun 2025 02:36:37 +0000
Message-ID: <416311.rc2144095785@nixpkgs.nixlore.dev>
In-Reply-To: <416311.patch.4baddbebedb1@nixpkgs.nixlore.dev>
References: <416311@nixpkgs.nixlore.dev> <416311.patch.4baddbebedb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416311#discussion_r2144095785
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quickshell/package.nix b/pkgs/by-name/qu/quickshell/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "quickshell-mirror";
> +    repo = "quickshell";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-DdE50ZJN/mKsSF/vc9hrMboOeJ7BST5DD6GNEXgVbWg=";
> +  };

fetch from original repo whenever possible.

```suggestion
  # alternative address: https://github.com/quickshell-mirror/quickshell
  src = fetchFromGitea {
    domain = "git.outfoxxed.me";
    owner = "quickshell";
    repo = "quickshell";
    tag = "v${finalAttrs.version}";
    hash = "";
  };
```
