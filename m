From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clang-tools: Improve wrapper script, add tests
Date: Thu, 17 Jul 2025 15:56:14 +0000
Message-ID: <354755.c3084593097@nixpkgs.nixlore.dev>
In-Reply-To: <354755@nixpkgs.nixlore.dev>
References: <354755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354755#issuecomment-3084593097
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lukash sure, something like this should work:
```nix
{
  inputs = {
    # ...

    nixpkgs-clang-tools = {
      url = "github:Patryk27/nixpkgs/improve-clang-tools";
    };

    # ...
  };

  # ...
}
```
```nix
{
  # ...

  nixpkgs = {
    overlays = [
      (final: prev: {
        clang-tools = inputs.nixpkgs-clang-tools.legacyPackages.x86_64-linux.clang-tools;
      })
    ];
  };

  # ...
}
```
