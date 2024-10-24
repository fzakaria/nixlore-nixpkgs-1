From: "universish" <universish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: I cannot run auth.appimage in NixOS. error while loading shared libraries: libepoxy.so.0
Date: Thu, 24 Oct 2024 00:38:32 +0000
Message-ID: <350383.c2433932541@nixpkgs.nixlore.dev>
In-Reply-To: <350383@nixpkgs.nixlore.dev>
References: <350383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350383#issuecomment-2433932541
X-GitHub-Login: universish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It gave an error because I misspelled the ` ;` character. the correct one is this:
```
programs.appimage.enable = true;
programs.appimage.binfmt = true;
programs.appimage.package = pkgs.appimage-run.override {
  extraPkgs = pkgs: [ pkgs.libepoxy ];
} ;
```

_______________________________________________________________________
PS: how did you write in color? what do I need to do to write in color on github.
