From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browsers: init at 0.5.8
Date: Tue, 03 Sep 2024 09:27:12 +0000
Message-ID: <338358.rc1741736613@nixpkgs.nixlore.dev>
In-Reply-To: <338358.patch.de1ce9394272@nixpkgs.nixlore.dev>
References: <338358@nixpkgs.nixlore.dev> <338358.patch.de1ce9394272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338358#discussion_r1741736613
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/browsers/package.nix b/pkgs/by-name/br/browsers/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  postInstall = ''
> +    install -m 444 \
> +        -D extra/linux/dist/software.Browsers.template.desktop \
> +        -t $out/share/applications
> +    mv $out/share/applications/software.Browsers.template.desktop $out/share/applications/software.Browsers.desktop
> +    substituteInPlace \
> +        $out/share/applications/software.Browsers.desktop \
> +        --replace 'Exec=€ExecCommand€' 'Exec=${pname} %u'

```suggestion
        --replace-fail 'Exec=€ExecCommand€' 'Exec=${pname} %u'
```
