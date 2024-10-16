From: "0-a-9-5-6" <0-a-9-5-6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: citrix_workspace
Date: Wed, 16 Oct 2024 16:46:51 +0000
Message-ID: <348868.c2417380841@nixpkgs.nixlore.dev>
In-Reply-To: <348868@nixpkgs.nixlore.dev>
References: <348868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348868#issuecomment-2417380841
X-GitHub-Login: 0-a-9-5-6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unfortunately adding `libogg` to `buildInputs` won't work, because there is no longer such a `.so` file in `libogg`...

```
$ nix build 'github:nixos/nixpkgs#libogg^*' --print-out-paths --no-link | xargs tree -L 3
/nix/store/lgahkajrfmjp7gnxqjdxg5vramp8j6v8-libogg-1.3.5-dev
├── include
│   └── ogg
│       ├── config_types.h
│       ├── ogg.h
│       └── os_types.h
├── lib
│   ├── cmake
│   │   └── Ogg
│   └── pkgconfig
│       └── ogg.pc
└── nix-support
    └── propagated-build-inputs
/nix/store/d77ipabcn7mwpn202zgn60jzazsrlihl-libogg-1.3.5-doc
└── share
    └── doc
        └── libogg
/nix/store/2yigrfracmb73n06j2583rw0mdg5n99b-libogg-1.3.5
└── lib
    └── libogg.a
```
