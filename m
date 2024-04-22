From: "pokon548" <pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wehat-uos: link license to prevent being garbage collected
Date: Mon, 22 Apr 2024 15:45:21 +0000
Message-ID: <305929.c2069959753@nixpkgs.nixlore.dev>
In-Reply-To: <305929@nixpkgs.nixlore.dev>
References: <305929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305929#issuecomment-2069959753
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > But why?
>
> Otherwise, if enable `nix.gc.automatic = true;` , or after a manual gc , it's need to repeat `nix-store --add-fixed sha256 license.tar.gz` before `nixos-rebuild`

Why don't you:
```
pkgs.wechat-uos.override {
  uosLicense = pkgs.fetchurl {
    url = "<YOU_KNOW_WHERE_TO_FIND_THIS_URL>";
    hash = "sha256-U3YAecGltY8vo9Xv/h7TUjlZCyiIQdgSIp705VstvWk=";
  };
};
```
