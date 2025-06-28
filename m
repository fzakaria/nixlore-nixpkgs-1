From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-rs: 0.5.0 -> 0.7.0
Date: Sat, 28 Jun 2025 17:16:55 +0000
Message-ID: <415771.c3015820458@nixpkgs.nixlore.dev>
In-Reply-To: <415771@nixpkgs.nixlore.dev>
References: <415771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415771#issuecomment-3015820458
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @GaetanLepage I can update to 0.6.1 if that would make this easier wrt patches!
> 
> Unfortunately, I still get the same error. I did backport the patch from [EricLBuehler/mistral.rs#1518](https://github.com/EricLBuehler/mistral.rs/pull/1518), and set `MISTRALRS_METAL_PRECOMPILE` to `false`. Nevertheless, it seems that it still tries to pre-compile shaders: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/15913644620/job/44886745269

Ok, nevermind, I didn't properly disabled it.
Now I was able to actually set the env variable to `0`.
However, the build fails with:
```
2025-06-28T17:10:17.7614060Z mistral-rs>    Compiling mistralrs-vision v0.6.0 (/private/tmp/nix-build-mistral-rs-0.6.0.drv-0/source/mistralrs-vision)
2025-06-28T17:10:18.7246240Z mistral-rs> error: couldn't read `mistralrs-paged-attn/src/metal/kernels/float8.metal`: No such file or directory (os error 2)
2025-06-28T17:10:18.7347550Z mistral-rs>    --> mistralrs-paged-attn/src/metal/kernels/mod.rs:103:44
2025-06-28T17:10:18.7456090Z mistral-rs>     |
2025-06-28T17:10:18.7558000Z mistral-rs> 103 |         file_system.insert("float8.metal", include_str!("float8.metal"));
2025-06-28T17:10:18.7664240Z mistral-rs>     |                                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
2025-06-28T17:10:18.7765280Z mistral-rs> 
2025-06-28T17:10:18.8270330Z mistral-rs> warning: mistralrs-paged-attn@0.6.0: Skipping Metal kernel precompilation (MISTRALRS_METAL_PRECOMPILE=0)
2025-06-28T17:10:18.8371330Z mistral-rs> error: could not compile `mistralrs-paged-attn` (lib) due to 1 previous error
2025-06-28T17:10:18.8474480Z mistral-rs> warning: build failed, waiting for other jobs to finish...
```

@EricLBuehler are you sure you haven't left any dependency on precompilation?
