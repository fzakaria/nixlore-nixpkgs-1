From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jedit: 5.2.0 -> 5.6.0-unstable-2023-11-19, adopt and rewrite
Date: Sun, 21 Apr 2024 19:06:47 +0000
Message-ID: <297255.rc1573887905@nixpkgs.nixlore.dev>
In-Reply-To: <297255.patch.142c5ec2dd6a@nixpkgs.nixlore.dev>
References: <297255@nixpkgs.nixlore.dev> <297255.patch.142c5ec2dd6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297255#discussion_r1573887905
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jedit/default.nix b/pkgs/applications/editors/jedit/default.nix
> @@ -1,63 +1,97 @@
> [...]
> -    sed -i "s|Icon=.*|Icon=$out/share/jEdit/icons/jedit-icon48.png|g" package-files/linux/deb/jedit.desktop
> -    mkdir -p $out/share/applications
> -    mv package-files/linux/deb/jedit.desktop $out/share/applications/jedit.desktop
> +    install -Dm644 package-files/linux/deb/jedit.desktop -t $out/share/applications
> +    sed -i "s|Icon=.*|Icon=$out/share/jEdit/icons/jedit-icon48.png|g" $out/share/applications/jedit.desktop
> +
> +    install -Dm755 package-files/linux/jedit $out/bin/jedit
> +    sed -i "s|/usr/share/jEdit/@jar.filename@|$out/share/jEdit/jedit.jar|g" $out/bin/jedit

```suggestion
    substituteInPlace $out/bin/jedit \
      --replace-fail "/usr/share/jEdit/@jar.filename@" "$out/share/jEdit/jedit.jar" 
```
