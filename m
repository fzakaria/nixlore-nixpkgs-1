From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git: 2.43.2 -> 2.44.0
Date: Sun, 25 Feb 2024 15:31:11 +0000
Message-ID: <291120.c1962975629@nixpkgs.nixlore.dev>
In-Reply-To: <291120@nixpkgs.nixlore.dev>
References: <291120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291120#issuecomment-1962975629
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why I received before the following error but rebasing on staging helped.

```
 ▶ command nix build .#git
error:
       … while evaluating a branch condition
         at /nix/store/yarql40vr9gw7nmz5xwcppj4jjira75y-source/pkgs/stdenv/booter.nix:99:7:
           98|     thisStage =
           99|       if args.__raw or false
             |       ^
          100|       then args'

       … in the right operand of the update (//) operator
         at /nix/store/yarql40vr9gw7nmz5xwcppj4jjira75y-source/pkgs/stdenv/booter.nix:84:7:
           83|       { allowCustomOverrides = index == 1; }
           84|       // (stageFun prevStage))
             |       ^
           85|     (lib.lists.reverseList stageFuns);

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: opening file '/nix/store/cqpfa455k04nx0as1x994d4h729ya2zj-update-autotools-gnu-config-scripts-hook.drv': No such file or directory
```
