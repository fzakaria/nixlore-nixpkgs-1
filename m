From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-24.11 no ordering with samba module settings
Date: Fri, 14 Mar 2025 21:08:19 +0000
Message-ID: <357829.c2725774211@nixpkgs.nixlore.dev>
In-Reply-To: <357829@nixpkgs.nixlore.dev>
References: <357829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357829#issuecomment-2725774211
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I came across another possible solution in [home-managers zsh module](https://github.com/nix-community/home-manager/blob/master/modules/programs/zsh.nix#L455) introduced in https://github.com/nix-community/home-manager/pull/6479. 

```
      initContent = mkOption {
        default = "";
        type = types.lines;
        example = lib.mkOrder 1000 ''
          echo "Hello, initContent!"
        '';
        description = "Content to be added to {file}`.zshrc`. To specify the order, use `lib.mkOrder`.";
      };
```

It uses `types.lines` to represent the content, and allows to insert lines with specific ordering using `lib.mkOrder`
