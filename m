From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pykeepass: 4.1.0 -> 4.1.0-post1
Date: Wed, 31 Jul 2024 18:41:14 +0000
Message-ID: <331001.c2261175402@nixpkgs.nixlore.dev>
In-Reply-To: <331001@nixpkgs.nixlore.dev>
References: <331001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331001#issuecomment-2261175402
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't build because CURL can't download it:

```
❯ nixos-rebuild build --flake ./
building the system configuration...
error: builder for '/nix/store/1w0f9sx43mwjzi25v0f29vjlcqw7k04k-source.drv' failed with exit code 1;
       last 10 log lines:
       > sourcing setup hook '/nix/store/aazf105snicrlvyzzbdj85sx4179rpfp-set-source-date-epoch-to-latest.sh'
       > sourcing setup hook '/nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh'
       >
       > trying https://github.com/libkeepass/pykeepass/archive/refs/tags/v4.1.0-post1.tar.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download source from any mirror
```

I tried nix-prefetch-url, but it also failed:

```
nix-prefetch-url --type sha256 https://github.com/libkeepass/pykeepass/archive/refs/tags/v4.1.0-post1.tar.gz
error: unable to download 'https://github.com/libkeepass/pykeepass/archive/refs/tags/v4.1.0-post1.tar.gz': HTTP error 404

       response body:

       404: Not Found
```

I was able to download the file using CURL, with the same URL. I then used `nix-store --add-fixed` to add it, but Nix still attempts to download the tarball, therefore it fails.
