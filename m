From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: motif
Date: Mon, 08 Apr 2024 05:57:42 +0000
Message-ID: <302449.c2041921675@nixpkgs.nixlore.dev>
In-Reply-To: <302449@nixpkgs.nixlore.dev>
References: <302449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302449#issuecomment-2041921675
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hydra agrees: https://hydra.nixos.org/job/nixpkgs/trunk/motif.x86_64-darwin/all

Looks like `motif` broke around Nov 2023. Possibly after `clang-16` update?

```
TextF.c:9352:13: error: call to undeclared function '_Xwcscpy'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
            wcscpy(wc, call_data->text->string.wide_char);
            ^
```
