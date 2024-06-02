From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.torch: add libnvrtc to torch's runpath
Date: Sun, 02 Jun 2024 05:30:51 +0000
Message-ID: <315694.c2143705335@nixpkgs.nixlore.dev>
In-Reply-To: <315694@nixpkgs.nixlore.dev>
References: <315694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315694#issuecomment-2143705335
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have manually tested the commit following @SomeoneSerge's suggestion.

## With the commit:
```console
Python 3.11.9 (main, Apr  2 2024, 08:25:04) [GCC 13.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import torch
>>> torch.randn(10, 10).to("cuda").det().item()
-1625.952880859375
>>>
```
## Without the commit:
```console
Python 3.11.9 (main, Apr  2 2024, 08:25:04) [GCC 13.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import torch
>>> torch.randn(10, 10).to("cuda").det().item()
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
RuntimeError: Error in dlopen for library libnvrtc.so.12and libnvrtc-26bfb51d.so.12
```
