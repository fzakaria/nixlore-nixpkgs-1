From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] decktape: init at 3.14.0
Date: Sun, 24 Nov 2024 21:26:19 +0000
Message-ID: <357118.c2496243738@nixpkgs.nixlore.dev>
In-Reply-To: <357118@nixpkgs.nixlore.dev>
References: <357118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357118#issuecomment-2496243738
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checked again and looks like `ungoogled-chromium` is causing it to time out. Not sure what the best practice is in nixpkgs but looks like https://github.com/NixOS/nixpkgs/pull/347015 is the only package that depends on `ungoogled-chromium` and a similar package [haylxon](https://search.nixos.org/packages?channel=unstable&show=haylxon) requires manually specifying the browser.

```
error: building of '/nix/store/c0c5nxq2jjh09h59507sljksaqy3qsqy-ungoogled-chromium-unwrapped-131.0.6778.85.drv^out,sandbox' from .drv file timed out after 3600 seconds
error: 1 dependencies of derivation '/nix/store/rkl8sqdpq4qbk3c2xwwyn6x3a1pggwix-ungoogled-chromium-131.0.6778.85.drv' failed to build
error: 3 dependencies of derivation '/nix/store/s6m0rvf7ig2rflxlwxrhn46cl77zinlb-decktape.drv' failed to build
```

Cc: @Pandapip1
