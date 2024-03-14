From: "mihaimaruseac" <mihaimaruseac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.magika: init at 0.5.0
Date: Thu, 14 Mar 2024 04:57:41 +0000
Message-ID: <291462.c1996465779@nixpkgs.nixlore.dev>
In-Reply-To: <291462@nixpkgs.nixlore.dev>
References: <291462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291462#issuecomment-1996465779
X-GitHub-Login: mihaimaruseac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my system, I can build and run `magika` with latest 3 versions of Python:

```console
[nixpkgs] λ /nix/store/f11snqhb04abrjp3iqxk9pn3nzqzcwpk-python3.12-magika-0.5.0/bin/magika --version
2024-03-13 20:54:52.760740086 [W:onnxruntime:Default, onnxruntime_pybind_state.cc:1983 CreateInferencePybindStateModule] Init provider bridge failed.
Magika version: 0.5.0
Default model: standard_v1

[nixpkgs] λ /nix/store/hgmxpa5zv6x8fynca0pk3xsfqmbpy2nk-python3.11-magika-0.5.0/bin/magika --version
2024-03-13 20:55:21.069316809 [W:onnxruntime:Default, onnxruntime_pybind_state.cc:1983 CreateInferencePybindStateModule] Init provider bridge failed.
Magika version: 0.5.0
Default model: standard_v1

[nixpkgs] λ /nix/store/pysmiqd6xfqhj8830pbm0v59lm9wdr0p-python3.10-magika-0.5.0/bin/magika --version
2024-03-13 21:48:58.309355061 [W:onnxruntime:Default, onnxruntime_pybind_state.cc:1983 CreateInferencePybindStateModule] Init provider bridge failed.
Magika version: 0.5.0
Default model: standard_v1
```

Cannot build for `python39` because one dependency does not support it

```nix
[nixpkgs] λ nix-build -A python39Packages.magika
error:
       … while evaluating the attribute 'drvPath'

         at /data/prg/nixpkgs/lib/customisation.nix:268:7:

          267|     in commonAttrs // {
          268|       drvPath = assert condition; drv.drvPath;
             |       ^
          269|       outPath = assert condition; drv.outPath;

       … while evaluating the attribute 'drvPath'

         at /data/prg/nixpkgs/lib/customisation.nix:268:7:

          267|     in commonAttrs // {
          268|       drvPath = assert condition; drv.drvPath;
             |       ^
          269|       outPath = assert condition; drv.outPath;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: ipython-8.20.0 not supported for interpreter python3.9
```

so I disabled building for that one (I think)
