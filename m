From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ringracers: init at 2.3
Date: Tue, 07 May 2024 14:14:01 +0000
Message-ID: <306820.rc1592558914@nixpkgs.nixlore.dev>
In-Reply-To: <306820.patch.e6fe91d18677@nixpkgs.nixlore.dev>
References: <306820@nixpkgs.nixlore.dev> <306820.patch.e6fe91d18677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306820#discussion_r1592558914
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/ringracers/package.nix b/pkgs/by-name/ri/ringracers/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +      name = "Dr. Robotnik's Ring Racers";
> +      exec = "ringracers";
> +      icon = "ringracers";
> +      comment = "This is Racing at the Next Level";
> +      desktopName = name;
> +      startupWMClass = ".ringracers-wrapped";
> +      categories = [ "Game" ];
> +    })

```suggestion
    (makeDesktopItem {
      name = "ringracers";
      exec = "ringracers";
      icon = "ringracers";
      comment = "This is Racing at the Next Level";
      desktopName = "Dr. Robotnik's Ring Racers";
      startupWMClass = ".ringracers-wrapped";
      categories = [ "Game" ];
    })
```

Now that the `desktopName` is much longer I no longer think it should be included in the filename.
(The file name is just `name+".desktop"`. This also means that you can get rid of the `rec`.
