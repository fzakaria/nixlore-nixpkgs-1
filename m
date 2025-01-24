From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotatsu-dl: init at v 0.5
Date: Fri, 24 Jan 2025 14:22:57 +0000
Message-ID: <375562.rc1928758547@nixpkgs.nixlore.dev>
In-Reply-To: <375562.patch.541a8b66e6ee@nixpkgs.nixlore.dev>
References: <375562@nixpkgs.nixlore.dev> <375562.patch.541a8b66e6ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375562#discussion_r1928758547
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kotatsu-dl/package.nix b/pkgs/by-name/ko/kotatsu-dl/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    # Make the wrapper executable
> +    chmod +x $out/bin/kotatsu-dl
> +  '';
> +
> +  meta = with pkgs.lib; {
> +    description = "Easy-to-use cli manga downloader with a 1k+ sources supported";
> +    license = licenses.gpl3;
> +  };

Expand the `meta` attrset with additional information. We also need a maintainer. Would you be willing to maintain the package yourself?

For the additional `meta` attributes, see [the manual for meta attributes](https://nixos.org/manual/nixpkgs/unstable/#chap-meta) such as `homepage`, `maintainers`, `platforms`, `longdescription`, etc.

For `meta.changelog`, use
```nix
      changelog = "https://github.com/KotatsuApp/kotatsu-dl/releases/tag/v${version}";
```
