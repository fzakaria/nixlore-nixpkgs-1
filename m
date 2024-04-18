From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] myxer: init at 1.3.0
Date: Thu, 18 Apr 2024 05:10:29 +0000
Message-ID: <304576.rc1569984811@nixpkgs.nixlore.dev>
In-Reply-To: <304576.patch.efd031124d90@nixpkgs.nixlore.dev>
References: <304576@nixpkgs.nixlore.dev> <304576.patch.efd031124d90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304576#discussion_r1569984811
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/my/myxer/package.nix b/pkgs/by-name/my/myxer/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  nativeBuildInputs = [ pkg-config wrapGAppsHook ];
> +
> +  buildInputs = [ libpulseaudio glib pango gtk3 ];
> +
> +  # Currently no tests are implemented, so we avoid building the package twice
> +  doCheck = false;
> +

`Myxer.desktop` have to be installed:

```
postInstall = ''
  install -Dm644 Myxer.desktop $out/share/applications/Myxer.desktop
'';
```
