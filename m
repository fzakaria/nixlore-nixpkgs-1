From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tagspaces: init at 5.9.2
Date: Mon, 28 Oct 2024 22:11:12 +0000
Message-ID: <336094.rc1819837456@nixpkgs.nixlore.dev>
In-Reply-To: <336094.patch.80fae1913e80@nixpkgs.nixlore.dev>
References: <336094@nixpkgs.nixlore.dev> <336094.patch.80fae1913e80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336094#discussion_r1819837456
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tagspaces/package.nix b/pkgs/by-name/ta/tagspaces/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +
> +    mkdir -p $out/bin $out/opt $out/share
> +    cp -R opt/TagSpaces $out/opt/
> +    cp -R usr/share/{applications,icons} $out/share
> +    substituteInPlace $out/share/applications/tagspaces.desktop \
> +      --replace-fail "/opt/TagSpaces/tagspaces" "$out/bin/tagspaces"
> +
> +    makeWrapper ${electron}/bin/electron $out/bin/tagspaces \

```suggestion
    makeWrapper ${lib.getExe electron} $out/bin/tagspaces \
```
