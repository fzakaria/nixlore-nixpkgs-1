From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefox, thunderbird: enable wrapped derivations for darwin
Date: Thu, 13 Feb 2025 22:17:22 +0000
Message-ID: <377863.c2657826216@nixpkgs.nixlore.dev>
In-Reply-To: <377863@nixpkgs.nixlore.dev>
References: <377863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377863#issuecomment-2657826216
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `sitespeed-io` failure is due to:

```
┏━ 1 Errors:
 ⋮
┃        >                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
┃        >   File "/nix/store/n0jxcjhzy78c64iqgl85s28spp76lz8p-python3.12-pyssim-0.6/lib/python3.12/site-packages/ssim/ssimlib.py", line 171, in cw_ssim_value
┃        >     cwtmatr1 = signal.cwt(sig1, signal.ricker, widths)
┃        >                ^^^^^^^^^^
┃        > AttributeError: module 'scipy.signal' has no attribute 'cwt'. Did you mean: 'czt'?
┃        For full logs, run 'nix log /nix/store/2can2h0hs7p4d09w6x636pv1ar04hrv2-python3.12-pyssim-0.6.drv'.
```

Which I don't even touch here.
