From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xppen_{3,4}: init at {3.4.9-240607,4.0.7-250117}; nixos/xppen: init
Date: Fri, 08 Aug 2025 09:12:56 +0000
Message-ID: <351647.c3167137572@nixpkgs.nixlore.dev>
In-Reply-To: <351647@nixpkgs.nixlore.dev>
References: <351647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351647#issuecomment-3167137572
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PlushIrony apologies, I only tested setting when I set the package, turns out it is necessary, try this:

```nix
{
  programs.xppen = {
    enable = true;
    package = pkgs-xppen.xppen_4;
  };
}
```

(The reason is, by default it tries `pkgs.xppen_4` which doesn't exist on your nixos-25.05 or nixos-unstable branch, so we need to specify `pkgs-xppen.xppen_4`to use it from this PR)
