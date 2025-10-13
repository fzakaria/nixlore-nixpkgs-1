From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Pangolin stack
Date: Mon, 13 Oct 2025 08:17:28 +0000
Message-ID: <400124.c3396365630@nixpkgs.nixlore.dev>
In-Reply-To: <400124@nixpkgs.nixlore.dev>
References: <400124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400124#issuecomment-3396365630
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you mean like this? @MRDGH2821 
```nix
  services.pangolin = {
    enable = true;
    settings = {
      flags = {
        disable_signup_without_invite = true;
        disable_user_create_org = true;
      };
    };

    baseDomain = "website.nl";
    letsEncryptEmail = "pangolin@${baseDomain}";
    openFirewall = true;
    environmentFile = "/etc/nixos/secrets/pangolin.env";
  };

```
