From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: epson-escpr2: `File "/nix/store/...-cups-progs/lib/cups/filter/epson-escpr-wrapper2" not available: No such file or directory`
Date: Tue, 03 Jun 2025 17:41:19 +0000
Message-ID: <394969.c2936457877@nixpkgs.nixlore.dev>
In-Reply-To: <394969@nixpkgs.nixlore.dev>
References: <394969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394969#issuecomment-2936457877
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue on nixos-unstable (last update about 10 days ago):

```
"File "/nix/store/n3g86l9n3ina4b6gm5rchn0rvjsans8b-cups-progs/lib/cups/filter/epson-escpr-wrapper" not available: No such file or directory"
```

This has worked fine for me in the past, but it started failing a few weeks ago, not sure when as I don't use my printer too often.

My [NixOS configuration](https://github.com/gvolpe/nix-config/blob/5bd897d8fc681b178c0520539eb6acfbbd6f05a7/system/configuration.nix#L125C5-L128C7) is rather simple:

```nix
services = {
  printing = {
    enable = true;
    drivers = [ pkgs.epson-escpr2 ];
  };
}
```

I don't add the driver anywhere else. Any ideas?
