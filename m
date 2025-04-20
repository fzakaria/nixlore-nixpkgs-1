From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/direnv: fix silent option
Date: Sun, 20 Apr 2025 10:44:05 +0000
Message-ID: <398717.c2817109989@nixpkgs.nixlore.dev>
In-Reply-To: <398717@nixpkgs.nixlore.dev>
References: <398717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398717#issuecomment-2817109989
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you mean by that? `cfg.silent` is in the check already.

```nix
    programs = {
      direnv.settings = lib.mkIf cfg.silent {
        global = {
          log_format = lib.mkDefault "-";
          log_filter = lib.mkDefault "^$";
        };
      };
```
