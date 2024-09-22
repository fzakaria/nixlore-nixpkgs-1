From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jellyseerr: add package option
Date: Sun, 22 Sep 2024 08:38:02 +0000
Message-ID: <276616.c2366087526@nixpkgs.nixlore.dev>
In-Reply-To: <276616@nixpkgs.nixlore.dev>
References: <276616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276616#issuecomment-2366087526
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sielicki I'm also curious on how you override the path, because if I just do

```nix
    package = pkgs.jellyseerr.overrideAttrs (old: {
      postPatch = ''
        sed -i "5i basePath: '/jellyseerr'," next.config.js
      '';
    });
```

Then it still redirects me to `/login`.
