From: "dliberalesso" <dliberalesso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: pcsc-safesign
Date: Sat, 19 Apr 2025 20:48:22 +0000
Message-ID: <370404.c2816861426@nixpkgs.nixlore.dev>
In-Reply-To: <370404@nixpkgs.nixlore.dev>
References: <370404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370404#issuecomment-2816861426
X-GitHub-Login: dliberalesso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I've got mine (from Serasa) to work with google-chrome-stable. Take a look at [this](https://github.com/dliberalesso/nix-config/blob/main/nixos/nixavell/pcscd.nix).

I had to add `pkgs.pcsc-safenet` as a plugin to `services.pcscd`.

For google-chrome to recognize it you have to add `${pcsc-safenet}/lib/libeToken.so` to  `~/.pki/nssdb`. I wrote a script for that, but I must run it manually for now.

For firefox to recognize it you have to do something like this:

```
programs.firefox = {
  enable = true;

  policies.SecurityDevices.Add = {
    eToken = "${pkgs.pcsc-safenet}/lib/libeToken.so";
  };
};
```
