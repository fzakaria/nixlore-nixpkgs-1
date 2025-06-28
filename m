From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware: amdgpu still broken on 20250621
Date: Sat, 28 Jun 2025 23:35:43 +0000
Message-ID: <419838.c3016149615@nixpkgs.nixlore.dev>
In-Reply-To: <419838@nixpkgs.nixlore.dev>
References: <419838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419838#issuecomment-3016149615
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ghostty also broke for me (using wayland with amd gpu), reverting to kernel 6.15.3 didn't fix it, I didn't try reverting the firmware (only found this issue afterwards). What fixed it for me, though, was making sure that ghostty used epoll instead of io_uring.

```nix
ghostty = pkgs.ghostty.overrideAttrs (_: {
  preBuild = ''
    shopt -s globstar
    sed -i 's/^const xev = @import("xev");$/const xev = @import("xev").Epoll;/' **/*.zig
    shopt -u globstar
  '';
});
```

edit: I have tried reverting to linux-firmware-20250613 and ghostty is still broken, so I guess it's totally unrelated.
