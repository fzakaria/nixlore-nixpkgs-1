From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uv: build with python builder to include python module
Date: Fri, 24 May 2024 05:18:37 +0000
Message-ID: <314183.c2128545581@nixpkgs.nixlore.dev>
In-Reply-To: <314183@nixpkgs.nixlore.dev>
References: <314183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314183#issuecomment-2128545581
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before:
```
/nix/store/m1bpll41w8vbx8zk18qcrlrv7y8pqnqy-uv-0.1.44
├── bin
│   └── uv
└── share
    ├── bash-completion
    │   └── completions
    │       └── uv.bash
    ├── fish
    │   └── vendor_completions.d
    │       └── uv.fish
    └── zsh
        └── site-functions
            └── _uv
```
After:
```
./result                                                                                                                                                   
├── bin                                                                                                                                                    
│   └── uv
├── lib
│   └── python3.11
│       └── site-packages
│           ├── uv
│           │   ├── __init__.py
│           │   ├── __main__.py
│           │   ├── __pycache__
│           │   │   ├── __init__.cpython-311.opt-1.pyc
│           │   │   ├── __init__.cpython-311.pyc
│           │   │   ├── __main__.cpython-311.opt-1.pyc
│           │   │   └── __main__.cpython-311.pyc
│           │   └── py.typed
│           └── uv-0.1.45.dist-info
│               ├── license_files
│               │   ├── LICENSE-APACHE
│               │   └── LICENSE-MIT
│               ├── METADATA
│               ├── RECORD
│               └── WHEEL
├── nix-support
│   └── propagated-build-inputs
└── share
    ├── bash-completion
    │   └── completions
    │       └── uv.bash
    ├── fish
    │   └── vendor_completions.d
    │       └── uv.fish
    └── zsh
        └── site-functions
            └── _uv
```
