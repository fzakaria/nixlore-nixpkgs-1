From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: init at 8.4.1
Date: Mon, 21 Jul 2025 21:07:07 +0000
Message-ID: <400941.c3098949171@nixpkgs.nixlore.dev>
In-Reply-To: <400941@nixpkgs.nixlore.dev>
References: <400941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400941#issuecomment-3098949171
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While this waits to be merged I have drafted an overlay https://github.com/boltzmannrain/nixpkgs/tree/bazel_8.3.1_overlay
Which can be consumed for example as
```nix
import <nixpkgs> {
  overlays = [
    (import "${builtins.fetchTarball {
      url = "https://github.com/boltzmannrain/nixpkgs/archive/de4d7916ae2c864bbe09e0fa8476377f591e8018.tar.gz"; # bazel_8.3.1_overlay
      sha256 = "13x2as1dh01q65mpiai5197zx2f4ivqwgwg0b897a8m03pscva7r";
    }}/overlay/overlay.nix")    
  ];
}
```
or
```nix
import <nixpkgs> {
  overlays = [
    (import "${builtins.fetchGit {
      url = "https://github.com/boltzmannrain/nixpkgs.git";
      rev = "de4d7916ae2c864bbe09e0fa8476377f591e8018"; # bazel_8.3.1_overlay
    }}/overlay/overlay.nix")
  ];
}
```
Maybe later on I'll make it more pretty, also fix tests FOD values for 8.3.1 etc or do other experimantal improvements
