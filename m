From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.156.2 -> 0.157.5
Date: Wed, 16 Oct 2024 18:42:50 +0000
Message-ID: <349103.c2417629372@nixpkgs.nixlore.dev>
In-Reply-To: <349103@nixpkgs.nixlore.dev>
References: <349103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349103#issuecomment-2417629372
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Anyone else has this problem?~~

```
# hangs for ever
❯ ~/src/nixpkgs/result/bin/zeditor .                                                                                                                          

❯ ~/src/nixpkgs/result/bin/zeditor --foreground .
/nix/store/zagrnm0c1hpa5agzwsrwcr992h6w9r9p-zed-editor-0.157.4/libexec/zed-editor: /nix/store/1w90l4fm5lzhlybipfilyjij2das6w98-openssl-3.0.14/lib/libssl.so.3: version `OPENSSL_3.2.0' not found (required by /nix/store/czkqnm2prg7lrhxpi7s04yv19xxkkfb5-curl-8.9.1/lib/libcurl.so.4)
```

It only happens when using direnv and:
```nix
  LD_LIBRARY_PATH = with pkgs; lib.makeLibraryPath [
    openssl
  ];
```

This doesn't block this PR, but I'm leaving this in case someone else has the same problem.
