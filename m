From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsStatic.toybox: fix macOS/linux build
Date: Fri, 04 Jul 2025 08:11:44 +0000
Message-ID: <422330.c3034924440@nixpkgs.nixlore.dev>
In-Reply-To: <422330@nixpkgs.nixlore.dev>
References: <422330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422330#issuecomment-3034924440
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Normal toybox build:

```
% otool -L result/bin/toybox
result/bin/toybox:
        /nix/store/3s1airkm7ajidqkvyj4x3cxqki38n6nl-libxcrypt-4.4.38/lib/libcrypt.2.dylib (compatibility version 3.0.0, current version 3.0.0)
        /nix/store/aiaj38lcmq5gvzirdbypqi3rrn19hxnb-libiconv-109/lib/libiconv.2.dylib (compatibility version 7.0.0, current version 7.0.0)
        /usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1292.100.5)
        /nix/store/2lgl105qr0wqhh6zsr6b0k5qc2xrbf21-libresolv-83/lib/libresolv.9.dylib (compatibility version 1.0.0, current version 1.0.0)
        /nix/store/9kg4lh56kqk163gn2vckisfz25scaq6m-libutil-72/lib/libutil.dylib (compatibility version 1.0.0, current version 1.0.0)
```

Static:

```
% otool -L result/bin/toybox
result/bin/toybox:
        /usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1292.100.5)
```
