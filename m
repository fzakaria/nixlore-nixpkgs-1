From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam crashes
Date: Mon, 04 Nov 2024 13:22:10 +0000
Message-ID: <353405.c2454704460@nixpkgs.nixlore.dev>
In-Reply-To: <353405@nixpkgs.nixlore.dev>
References: <353405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353405#issuecomment-2454704460
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error log is saying that the `attr` lib is missing. Can you try using this workaround?
```nix
programs.steam = {
    enable = true;
    package = pkgs.steam.override {
      extraPkgs = pkgs:
        with pkgs; [
          attr
        ];
    };
};
```
