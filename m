From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wealthfolio: 1.1.2 -> 1.1.3
Date: Fri, 30 May 2025 14:41:54 +0000
Message-ID: <412026.c2922588218@nixpkgs.nixlore.dev>
In-Reply-To: <412026@nixpkgs.nixlore.dev>
References: <412026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412026#issuecomment-2922588218
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error is:
```
wealthfolio-aarch64-linux> - Using dynamic import() to code-split the application
wealthfolio-aarch64-linux> - Use build.rollupOptions.output.manualChunks to improve chunking: https://rollupjs.org/configuration-options/#output-manualchunks
wealthfolio-aarch64-linux> - Adjust chunk size limit for this warning via build.chunkSizeWarningLimit.
wealthfolio-aarch64-linux> ✓ built in 1m 16s
wealthfolio-aarch64-linux>        Error failed to build app:
wealthfolio-aarch64-linux>     - Target aarch64-unknown-linux-gnu does not exist. Please run `rustup target list` to see the available targets.
error: builder for '/nix/store/f6n40ipf8dq1p5jy7i3sgkxzkvx174jr-wealthfolio-1.1.3.drv' failed with exit code 1;
       last 25 log lines:
       > dist/assets/ibm-plex-mono-latin-ext-300-normal-DIaTEU43.woff2        13.34 kB
       > dist/assets/ibm-plex-mono-latin-200-normal-BYYb3nFS.woff             13.36 kB
       > dist/assets/ibm-plex-mono-latin-ext-500-normal-Dn-cqWhb.woff2        13.42 kB
       > dist/assets/ibm-plex-mono-latin-ext-700-normal-ChDdxD0n.woff2        13.42 kB
       > dist/assets/ibm-plex-mono-latin-ext-200-normal-Bwkz-wRb.woff2        13.43 kB
       > dist/assets/ibm-plex-mono-latin-ext-600-normal-5raxGPWx.woff2        14.24 kB
       > dist/assets/ibm-plex-mono-latin-ext-400-italic-BE4uS8v8.woff2        14.47 kB
       > dist/assets/ibm-plex-mono-latin-300-normal-DlSp0cKi.woff2            14.80 kB
       > dist/assets/ibm-plex-mono-latin-400-normal-Dm_PoFIZ.woff2            14.81 kB
       > dist/assets/ibm-plex-mono-latin-700-normal-QW6cfU13.woff2            14.96 kB
       > dist/assets/ibm-plex-mono-latin-500-normal-C_OblDzq.woff2            14.99 kB
       > dist/assets/ibm-plex-mono-latin-200-normal-Dt5WU_3X.woff2            15.02 kB
       > dist/assets/ibm-plex-mono-latin-400-italic-oc-n-I2i.woff             15.05 kB
       > dist/assets/ibm-plex-mono-latin-600-normal-rgB1DpUr.woff2            15.70 kB
       > dist/assets/ibm-plex-mono-latin-400-italic-D4A3AD7-.woff2            16.51 kB
       > dist/assets/index-Bo0rS85n.css                                       92.06 kB │ gzip:  15.39 kB
       > dist/assets/index-CR0pdPcv.js                                     2,032.67 kB │ gzip: 593.88 kB
       >
       > (!) Some chunks are larger than 500 kB after minification. Consider:
       > - Using dynamic import() to code-split the application
       > - Use build.rollupOptions.output.manualChunks to improve chunking: https://rollupjs.org/configuration-options/#output-manualchunks
       > - Adjust chunk size limit for this warning via build.chunkSizeWarningLimit.
       > ✓ built in 1m 16s
       >        Error failed to build app:
       >     - Target aarch64-unknown-linux-gnu does not exist. Please run `rustup target list` to see the available targets.
       For full logs, run:
         nix log /nix/store/f6n40ipf8dq1p5jy7i3sgkxzkvx174jr-wealthfolio-1.1.3.drv
error: 1 dependencies of derivation '/nix/store/jcpvgmwjrg5kd7hagfy048df0g2v4csd-review-shell.drv' failed to build
```

Might be worthwhile marking this as broken on aarch64-linux.
