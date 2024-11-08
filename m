From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marktext: build from source
Date: Fri, 08 Nov 2024 06:42:30 +0000
Message-ID: <354253.rc1833788016@nixpkgs.nixlore.dev>
In-Reply-To: <354253.patch.68e8a6ef35c0@nixpkgs.nixlore.dev>
References: <354253@nixpkgs.nixlore.dev> <354253.patch.68e8a6ef35c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354253#discussion_r1833788016
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/marktext/package.nix b/pkgs/by-name/ma/marktext/package.nix
> @@ -0,0 +1,163 @@
> [...]
> +    libsecret
> +    xorg.libX11
> +    xorg.libxkbfile
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace src/common/filesystem/paths.js \
> +      --replace-fail "process.resourcesPath" "'$out/opt/marktext/resources'"

```suggestion
      --replace-fail "process.resourcesPath" "'$out/opt/marktext/resources'"
    substituteInPlace src/main/cli/index.js \
      --replace-fail "process.argv.slice(1)" "process.argv.slice(2)"
```
