From: "mobid" <mobid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] g-golf: init at 0.8.5
Date: Thu, 19 Jun 2025 16:29:18 +0000
Message-ID: <410234.c2988645788@nixpkgs.nixlore.dev>
In-Reply-To: <410234@nixpkgs.nixlore.dev>
References: <410234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410234#issuecomment-2988645788
X-GitHub-Login: mobid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For peg-solitaire and clipboard is this correct behaviour. I will ask package maintainer for sure.

About other two: I forget that g-golf (if you use cairo) need last version of guile-cairo [1] to work. I have this version in overlay so it was working for me:
```nix
guile-cairo.overrideAttrs (s: {
  src = fetchgit {
    url = "https://git.savannah.gnu.org/git/guile-cairo.git";
    rev = "fa2ff12e5e01966d5dcd8cfb7d5f29324b814223";
    hash = "sha256-yrI4VjMSFVvtxtY+JLrDXAYfCUAM3UkAFBSW5p8F5g8=";
  };
  nativeBuildInputs = [ autoconf automake texinfo ]
                      ++ s.nativeBuildInputs;

  preConfigure = ''
    autoreconf -fvi
  '';
})
```
How can we deal with this. Can I put last version into `all-packages.nix` under name `guile-cairo-next`?

[1] https://cgit.git.savannah.gnu.org/cgit/guile-cairo.git/ (last few commits are needed)
