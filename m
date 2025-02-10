From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roslyn-ls: 4.14.0-1.25060.2 -> 4.14.0-1.25074.7
Date: Mon, 10 Feb 2025 08:36:49 +0000
Message-ID: <379787.c2647274631@nixpkgs.nixlore.dev>
In-Reply-To: <379787@nixpkgs.nixlore.dev>
References: <379787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379787#issuecomment-2647274631
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tilupe you can use something like that:
```nix
let
  # FIXME once stdio lands in unstable
  # https://github.com/NixOS/nixpkgs/pull/379787
  inherit
    ((builtins.getFlake "github:konradmalik/nixpkgs/1cd039866ff4728d85430ba66af60ba790a4789b")
      .legacyPackages.${pkgs.system}
    )
    roslyn-ls
    ;
in {
  # then install system-wide
  environment.systemPackages = [ roslyn-ls ];
  # or hm
  home.packages = [ roslyn-ls ];
  # or something else, depends on your nix configuration
}
```
