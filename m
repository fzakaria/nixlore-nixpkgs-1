From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] netop: init at 0.1.4
Date: Tue, 02 Jan 2024 19:51:34 +0000
Message-ID: <276453.rc1439769225@nixpkgs.nixlore.dev>
In-Reply-To: <276453.rc1436154755@nixpkgs.nixlore.dev>
References: <276453@nixpkgs.nixlore.dev> <276453.rc1436154755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276453#discussion_r1439769225
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netop/package.nix b/pkgs/by-name/ne/netop/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  LIBPCAP_LIBDIR = lib.makeLibraryPath [ libpcap ];
> +  LIBPCAP_VER = libpcap.version;
> +
> +  cargoSha256 = "5vbv4w17DdaTKuF3vQOfv74I8hp2Zpsp40ZlF08qWlc=";
> +
> +  meta = with lib; {
> +    description = "Network Top -- Help you monitor network traffic with bpf";

Thanks, and I see your points on the name. I still think that the description would better without the 'Network Top' as don't directly describes what the package does and is more succinct expressed by stating that it is just a network monitor using bpf.

However, I made a mistake in my suggestion as well. So here is a new one that makes a bit more sense.
```suggestion
    description = "A network monitor using bpf";
```

[Cite:](https://github.com/NixOS/nixpkgs/blob/3cb442f49442e3dc76ecc661fbe236362396da8e/doc/stdenv/meta.chapter.md?plain=1)
### `description` {#var-meta-description}

A short (one-line) description of the package.
This is displayed on [search.nixos.org](https://search.nixos.org/packages).

Don’t include a period at the end. Don’t include newline characters. Capitalise the first character. For brevity, don’t repeat the name of package --- just describe what it does.

Wrong: `"libpng is a library that allows you to decode PNG images."`

Right: `"A library for decoding PNG images"`
