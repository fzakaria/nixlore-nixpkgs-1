From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-car: init at 2.16.0
Date: Sun, 15 Feb 2026 16:06:12 +0000
Message-ID: <423507.rc2809650810@nixpkgs.nixlore.dev>
In-Reply-To: <423507.patch.49c595eeac6d@nixpkgs.nixlore.dev>
References: <423507@nixpkgs.nixlore.dev> <423507.patch.49c595eeac6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423507#discussion_r2809650810
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-car/package.nix b/pkgs/by-name/go/go-car/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  buildInputs = [ libpcap ];
> +
> +  ldflags = [ "-s" ];
> +
> +  meta = {
> +    description = "Content addressable archive utility";
> +    homepage = "https://github.com/ipld/go-car";
> +    changelog = "${finalAttrs.meta.homepage}/releases/tag/${finalAttrs.src.tag}";

```suggestion
    changelog = "https://github.com/ipld/go-car/releases/tag/${finalAttrs.src.tag}";
```
I would not use `finalAttrs` here. Convention is to just do that instead
