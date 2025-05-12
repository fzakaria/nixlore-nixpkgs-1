From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scrypted: init at 0.139.0
Date: Mon, 12 May 2025 14:43:13 +0000
Message-ID: <404971.c2872859088@nixpkgs.nixlore.dev>
In-Reply-To: <404971@nixpkgs.nixlore.dev>
References: <404971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404971#issuecomment-2872859088
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version of `portable-python` that scrypted `0.139.0` uses is [`0.1.114`](https://www.npmjs.com/package/@bjia56/portable-python/v/0.1.114?activeTab=code), which obviously doesn't ship `cpython-v3.9.22-build.1`, only `cpython-v3.9.21-build.0`. So I guess it would start working when scrypted bumps their `py` dependency. I get the following error:

```
e Tensorflow Lite Object Detection @scrypted/tensorflow-lite error Error: spawn /home/tomvd/.scrypted/volume/plugins/@scrypted/tensorflow-lite/py/0.1.114/python-headless-3.9.21-linux-x86_64/bin/python ENOENT
```

Because this version of `@scrypted/tensorflow-lite/py` doesn't patch its binaries correctly for NixOS.

When I patch `server/package.json` even further:
```jq
.dependencies.py |= "npm:@bjia56/portable-python@^0.1.131"
```

I only get `libedgetpu.so.1: cannot open shared object file: No such file or directory` but this is expected, as I didn't install that library anywhere, but that library is deprecated anyways so as far as I'm concerned it is working fine!

Should this change get included in this PR or should we wait for upstream?
