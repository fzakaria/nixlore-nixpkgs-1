From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.triton*: 2.1.0 -> 3.0.0
Date: Sat, 20 Jul 2024 15:03:34 +0000
Message-ID: <328247.rc1685463350@nixpkgs.nixlore.dev>
In-Reply-To: <328247@nixpkgs.nixlore.dev>
References: <328247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328247#discussion_r1685463350
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/0000-dont-download-ptxas.patch b/pkgs/development/python-modules/openai-triton/0000-dont-download-ptxas.patch

Instead of manually deleting all invocations of def download_and_copy, I'd suggest we commit a smaller patch that we wouldn't have to rebase as often. E.g.:

```diff
- def download_and_copy(name, src_path, variable, version, url_func):
+ def download_and_copy(*args, **kwargs):
+     print(f"Ignoring download_and_copy(*{args}, **{kwargs})")
+     return
```
