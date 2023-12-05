From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dnf4: init at 4.18.1
Date: Tue, 05 Dec 2023 00:49:37 +0000
Message-ID: <266635.c1839812044@nixpkgs.nixlore.dev>
In-Reply-To: <266635@nixpkgs.nixlore.dev>
References: <266635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266635#issuecomment-1839812044
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, these two binaries seem to not find a link target:

```shell
$ fd --no-ignore --hidden -L . results/    --type x -x bash -c 'ldd {} | grep "not found" -q && echo {}' 2>/dev/null
results/libdnf.py/lib/python3.11/site-packages/hawkey/test/_hawkey_test.so
results/python310Packages.libdnf/lib/python3.10/site-packages/hawkey/test/_hawkey_test.so
```

Are they even needed?
