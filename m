From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperwork: fix installing translations
Date: Sun, 05 Jan 2025 01:15:06 +0000
Message-ID: <370379.rc1903177554@nixpkgs.nixlore.dev>
In-Reply-To: <370379.patch.b4b301c5e0d7@nixpkgs.nixlore.dev>
References: <370379@nixpkgs.nixlore.dev> <370379.patch.b4b301c5e0d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370379#discussion_r1903177554
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperwork/src.nix b/pkgs/applications/office/paperwork/src.nix
> @@ -1,14 +1,40 @@
> [...]
> +          hash = "sha256-VUT86kF0ZHLGK457ZrrIBMeiZqg/rPRpbkBA/ua9rU8=";
> +        })
> +      ];
> +
> +      installPhase = ''
> +        cp -r . $out
> +      '';
> +    };

```suggestion
    srcOnly {
      pname = "paperwork-patched-src";
      inherit version;
      src = actual_src;

      patches = [
        # fix installing translations
        # remove on next release
        (fetchpatch {
          url = "https://gitlab.gnome.org/World/OpenPaperwork/paperwork/-/commit/b8e2633ace0f3d9d57e68c27db8f594b8a5ddd7e.patch";
          hash = "sha256-VUT86kF0ZHLGK457ZrrIBMeiZqg/rPRpbkBA/ua9rU8=";
        })
      ];
    };
```

... and I'd even go further and inline `actual_src`, since it only is used once.
