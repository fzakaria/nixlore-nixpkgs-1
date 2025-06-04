From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tldx: init at 1.2.6
Date: Wed, 04 Jun 2025 22:08:03 +0000
Message-ID: <412998.rc2127523666@nixpkgs.nixlore.dev>
In-Reply-To: <412998.patch.df69de18617a@nixpkgs.nixlore.dev>
References: <412998@nixpkgs.nixlore.dev> <412998.patch.df69de18617a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412998#discussion_r2127523666
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tl/tldx/package.nix b/pkgs/by-name/tl/tldx/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  vendorHash = "sha256-+I1fFsHnOMK8oW810fj2cmD3jdunSFL/btaxLZCXcts=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.version=v${finalAttrs.version}"
> +    "-X main.commit=${finalAttrs.src.tag}"

Using `finalAttrs.src.tag` is bad practice because someone could override src to something that doesn't have a tag attribute. It would be best to just remove this, or if it's really needed set it to `finalAttrs.version`.
```suggestion
```
