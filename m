From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd's udevadm fails in extra-utils
Date: Tue, 15 Oct 2024 02:36:16 +0000
Message-ID: <331907.c2412690141@nixpkgs.nixlore.dev>
In-Reply-To: <331907@nixpkgs.nixlore.dev>
References: <331907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331907#issuecomment-2412690141
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing with this overlay if it fixes the issue:
```nix
systemd.override {
  stdenv = stdenv.override {
    cc = stdenv.cc.override {
      inherit (gnuStdenv.cc) bintools;
    };
  };
}
```
