From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wechat-uos: init at 1.0.0.238
Date: Wed, 13 Mar 2024 16:43:02 +0000
Message-ID: <293730.rc1523599387@nixpkgs.nixlore.dev>
In-Reply-To: <293730.patch.62232e8d7eab@nixpkgs.nixlore.dev>
References: <293730@nixpkgs.nixlore.dev> <293730.patch.62232e8d7eab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293730#discussion_r1523599387
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wechat-uos/package.nix b/pkgs/by-name/we/wechat-uos/package.nix
> @@ -0,0 +1,221 @@
> [...]
> +, glib
> +, systemd
> +, libva
> +, libGL
> +, libnotify
> +, buildFHSEnv
> +, writeShellScript
> +}:

New suggestion: this makes it easy for end user to supply the license via an `.override`

```suggestion
, /**
    License for wechat-uos, packed in a gz archive named "license.tar.gz".
    It should have the following files:

    license.tar.gz
    ├── etc
    │   ├── lsb-release
    │   └── os-release
    └── var
      ├── lib
      │   └── uos-license
      │       └── .license.json
      └── uos
          └── .license.key
  */
  uosLicense ? requireFile {
    name = "license.tar.gz";
    url = "https://www.uniontech.com";
    sha256 = "53760079c1a5b58f2fa3d5effe1ed35239590b288841d812229ef4e55b2dbd69";
  }
}:
```
