From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ciscoPacketTracer8: Broken symlink while trying to build
Date: Sat, 08 Feb 2025 14:12:38 +0000
Message-ID: <380374.c2645729918@nixpkgs.nixlore.dev>
In-Reply-To: <380374@nixpkgs.nixlore.dev>
References: <380374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380374#issuecomment-2645729918
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/380309 fixes this

Until that's merged, you can include that PR in your flake, or use this workaround:
```nix
  environment.systemPackages = with pkgs; [
    (ciscoPacketTracer8.overrideAttrs {
      dontCheckForBrokenSymlinks = true;
     })
  ];
```
