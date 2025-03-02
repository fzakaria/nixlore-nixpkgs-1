From: "freshprince" <freshprince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat: Expose dev output
Date: Sun, 02 Mar 2025 17:34:21 +0000
Message-ID: <385850.c2692829526@nixpkgs.nixlore.dev>
In-Reply-To: <385850@nixpkgs.nixlore.dev>
References: <385850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385850#issuecomment-2692829526
X-GitHub-Login: freshprince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the commit should be changed to move headers to dev output or simiar.

With this patch the header already ends up in the dev output.

```
$ nix-build -A weechat-unwrapped.dev -o weechat
/nix/store/43pini8l82yynkmnllj0vp59zkgk78f0-weechat-4.5.1-dev
$ tree weechat-dev
weechat-dev
├── include
│   └── weechat
│       └── weechat-plugin.h
├── lib
│   └── pkgconfig
│       └── weechat.pc
└── nix-support
    └── propagated-build-inputs

6 directories, 3 files
```

I also have now checked if there's already a package in nixpkgs that uses weechat-unwrapped as buildInput but I couldn't find any.
