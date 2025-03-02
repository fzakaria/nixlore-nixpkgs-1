From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] losslesscut: init at 3.64.0
Date: Sun, 02 Mar 2025 13:51:21 +0000
Message-ID: <385535.c2692743416@nixpkgs.nixlore.dev>
In-Reply-To: <385535@nixpkgs.nixlore.dev>
References: <385535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385535#issuecomment-2692743416
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also part of https://github.com/NixOS/nixpkgs/issues/296939

Localization now works.
Tested in configuration.nix with:
```nix
nixpkgs.overlays = [
  (self: super: {
    pkgsLocal = import /home/nixpkgs {
      inherit (super.stdenv) system;
    };
    losslesscut = self.pkgsLocal.losslesscut;
  })
];

systemPackages = with pkgs; [ losslesscut ];
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: ``nixpkgs-review pr 385535``

Logs: https://github.com/KSJ2000/nixpkgs-review-gha/actions/runs/13615990572

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- losslesscut
