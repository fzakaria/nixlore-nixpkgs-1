From: "universish" <universish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: I cannot run auth.appimage in NixOS. error while loading shared libraries: libepoxy.so.0
Date: Thu, 24 Oct 2024 01:58:51 +0000
Message-ID: <350383.c2434069460@nixpkgs.nixlore.dev>
In-Reply-To: <350383@nixpkgs.nixlore.dev>
References: <350383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350383#issuecomment-2434069460
X-GitHub-Login: universish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to do a lot of editing. it was giving me an error when I didn't write the code correctly. i did the correct spelling of the code. this is the correct spelling of the latest version.

First I reinstalled appimage-run:
`nix-env -iA nixos.appimage-run`
Then;
I added the following lines to the configuration.nix file and saved it:

```
  programs.appimage = {
    enable = true;
    binfmt = true;
    package = pkgs.appimage-run.override {
      extraPkgs = pkgs: [ pkgs.libepoxy ];
    };
  };
```

Then;
`sudo nixos-rebuild switch`, rebuilt without error. Then I typed `appimage-run ente-auth-v4.0.2-x86_64.AppImage` and it gave the error “libepoxy.so.0: cannot open shared object file” again.
