From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] menulibre: init at 2.2.3
Date: Sun, 21 Jan 2024 00:43:54 +0000
Message-ID: <264513.rc1460697151@nixpkgs.nixlore.dev>
In-Reply-To: <264513.patch.0fb4434d0e90@nixpkgs.nixlore.dev>
References: <264513@nixpkgs.nixlore.dev> <264513.patch.0fb4434d0e90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264513#discussion_r1460697151
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/menulibre/package.nix b/pkgs/by-name/me/menulibre/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    mainProgram = "menulibre";
> +    platforms = platforms.linux;
> +  };
> +
> +  passthru.tests.version = testers.testVersion {
> +    package = menulibre;
> +    command = "HOME=$TMPDIR menulibre --version | cut -d' ' -f2";
> +  };

```suggestion
  passthru.tests.version = testers.testVersion {
    package = menulibre;
    command = "HOME=$TMPDIR menulibre --version | cut -d' ' -f2";
  };

  meta = with lib; {
    description = "An advanced menu editor with an easy-to-use interface";
    homepage = "https://bluesabre.org/projects/menulibre";
    license = licenses.gpl3Plus;
    maintainers = with maintainers; [ lelgenio ];
    mainProgram = "menulibre";
    platforms = platforms.linux;
  };
```
According to the contributing guide, meta should be at the end.
