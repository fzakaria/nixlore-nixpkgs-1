From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libmodsecurity: 3.0.13 -> 3.0.14
Date: Wed, 05 Mar 2025 16:48:50 +0000
Message-ID: <385139.c2701510590@nixpkgs.nixlore.dev>
In-Reply-To: <385139@nixpkgs.nixlore.dev>
References: <385139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385139#issuecomment-2701510590
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nignx does not catch up the module:

```
adding module in /nix/store/573igljdk2grkyjilgblzyq9pdwwbkkw-modsecurity-nginx
checking for ModSecurity library ... not found
checking for ModSecurity library in /usr/local/modsecurity ... not found
 ./configure: error: ngx_http_modsecurity_module requires the ModSecurity library.
 ```

despite

```
]$ tree result
result
├── bin
│   └── modsec-rules-check
├── lib
│   ├── libmodsecurity.la
│   ├── libmodsecurity.so -> libmodsecurity.so.3.0.14
│   ├── libmodsecurity.so.3 -> libmodsecurity.so.3.0.14
│   └── libmodsecurity.so.3.0.14
└── share
    └── modsecurity
        ├── AUTHORS
        ├── CHANGES
        ├── LICENSE
        ├── modsecurity.conf-recommended
        ├── README.md
        └── unicode.mapping
```

(when trying to build `libmodsecurity.tests`)
