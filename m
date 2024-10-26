From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: curl: (77) error setting certificate file
Date: Sat, 26 Oct 2024 06:36:36 +0000
Message-ID: <351312.c2439392442@nixpkgs.nixlore.dev>
In-Reply-To: <351312@nixpkgs.nixlore.dev>
References: <351312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351312#issuecomment-2439392442
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had exactly the same issue yesterday when reviewing pr https://github.com/NixOS/nixpkgs/pull/350779 with nixpkgs-review

```
hese 3 derivations will be built:
  /nix/store/99nxp0xcys0mgkif8in62ncw21ifsr47-source.drv
  /nix/store/ydlxr4bi1imfw4wnbyzndr5qbr4l9blm-bitwuzla-0.6.0.drv
  /nix/store/hwpkfbd31miz1akc9kr9qfygbiv9081n-review-shell.drv
source> building '/nix/store/99nxp0xcys0mgkif8in62ncw21ifsr47-source.drv'
source> error checking the existence of https://tarballs.nixos.org//sha256-xO9+hixboGaCAIi01sWuIYtPamIwUpiTujmOD60NEm0=:
source> curl: (77) error setting certificate file: /nix/store/pd56ggd50sxnaggw5c533na2w10sncg3-nss-cacert-3.104/etc/ssl/certs/ca-bundle.crt
source> 
source> trying https://github.com/bitwuzla/bitwuzla/archive/0.6.0.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
source> curl: (77) error setting certificate file: /nix/store/pd56ggd50sxnaggw5c533na2w10sncg3-nss-cacert-3.104/etc/ssl/certs/ca-bundle.crt
source> error: cannot download source from any mirror
```

I am on NixOS 24.04 x86_64-linux
