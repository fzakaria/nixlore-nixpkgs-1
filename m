From: "Hjdskes" <Hjdskes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Package Bitwarden desktop for macOS
Date: Fri, 12 Apr 2024 07:33:17 +0000
Message-ID: <303417.c2051184057@nixpkgs.nixlore.dev>
In-Reply-To: <303417@nixpkgs.nixlore.dev>
References: <303417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303417#issuecomment-2051184057
X-GitHub-Login: Hjdskes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What was the error?

I think it's failing in some Electon related build set up, but I don't know enough about how that works to know if this is a nixpkgs-cache miss on my side (and my laptop is behind on what it's pulling) or if this package should be built on my machine when building bitwarden:

```
error: src/content/test/data/gpu/webcodecs/copyTo.html: No such file or directory
/nix/store/ym5fm2km11rn0fb6z6n6zd16fwi5p159-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/fbd4wbgknpgns5pcr6h5xnyrmagnqi2n-electron-unwrapped-28.2.10.drv' failed with exit code 1;
       last 10 log lines:
       > applying in src: enable_partition_alloc_ref_count_size.patch
       > applying in src: ensure_an_axcontext_before_painting.patch
       > applying in src: safely_crash_on_dangling_profile.patch
       > applying in src: prevent_mojotrap_event_re-ordering.patch
       > applying in src: m122_cherry_pick_cve-2024-25062_libxml_fix.patch
       > applying in src: allowlist_devtools_for_file_access_permission.patch
       > applying in src: update_crashpad_to_37afd37401253ebcebcf6e07ce15c8cfecb1a1cc.patch
       > applying in src: m122_webcodecs_disable_async_videoframe_readback_to_mitigate_a.patch
       > error: src/content/test/data/gpu/webcodecs/copyTo.html: No such file or directory
       > /nix/store/ym5fm2km11rn0fb6z6n6zd16fwi5p159-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/fbd4wbgknpgns5pcr6h5xnyrmagnqi2n-electron-unwrapped-28.2.10.drv'.
error: 1 dependencies of derivation '/nix/store/p0nsdrxfxz6lprhgb219wv8svwmxnb73-electron-28.2.10.drv' failed to build
error: 1 dependencies of derivation '/nix/store/h3g7x3lqkiaxl62r388rbm0rm5brx0rz-bitwarden-desktop-2024.3.0.drv' failed to build
```

Full output: https://gist.github.com/Hjdskes/6e349547c6d423222280178f3ffa56f0
