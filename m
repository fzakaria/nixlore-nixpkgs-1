From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argc: 1.14.0 -> 1.19.0
Date: Fri, 05 Jul 2024 03:15:48 +0000
Message-ID: <324665.c2209915402@nixpkgs.nixlore.dev>
In-Reply-To: <324665@nixpkgs.nixlore.dev>
References: <324665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324665#issuecomment-2209915402
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the problem is that we expect the Unicode associative array value be preserved as something like `"世界"`, but it turns out to be `$'\344\270\226\347\225\214'`.

 `$'\344\270\226\347\225\214'` is just the UTF-8-encoded `"世界"` [in octal](https://www.gnu.org/software/bash/manual/html_node/ANSI_002dC-Quoting.html). Guess what,

```console
$ echo $'\344\270\226\347\225\214'
世界
```
