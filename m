From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox-gnome-theme: init at 131
Date: Fri, 24 May 2024 10:47:40 +0000
Message-ID: <314231.rc1613278995@nixpkgs.nixlore.dev>
In-Reply-To: <314231.patch.4b1466a46dcb@nixpkgs.nixlore.dev>
References: <314231@nixpkgs.nixlore.dev> <314231.patch.4b1466a46dcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314231#discussion_r1613278995
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefox-gnome-theme/package.nix b/pkgs/by-name/fi/firefox-gnome-theme/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  # Only copy necessary files
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -d $out
> +    cp -ra ./configuration ./theme ./icon.svg ./userChrome.css ./userContent.css -t $out
> +    install -Dm 644 ./README.md -t $doc/share/doc/${finalAttr.pname}/

```suggestion
    install -Dm 644 ./README.md -t $doc/share/doc/firefox-gnome-theme/
```
