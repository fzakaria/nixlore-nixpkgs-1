From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: luaPackages.dkjson
Date: Sat, 10 Aug 2024 20:26:53 +0000
Message-ID: <333761.c2282269297@nixpkgs.nixlore.dev>
In-Reply-To: <333761@nixpkgs.nixlore.dev>
References: <333761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333761#issuecomment-2282269297
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I worked around it with an overlay:

```
final: prev: {
  luajit = prev.luajit.override {
    packageOverrides = luafinal: luaprev: {
      # https://github.com/NixOS/nixpkgs/issues/333761
      dkjson = luaprev.dkjson.overrideAttrs (finalAttrs: prevAttrs: {
        src = final.fetchurl {
          inherit (prevAttrs.src) url;
          hash = "sha256-JOjNO+uRwchh63uz+8m9QYu/+a1KpdBHGBYlgjajFTI=";
        };
      });
    };
  };

  luajitPackages = final.luajit.pkgs;
}
```
