From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readest: 0.9.57 -> 0.9.58
Date: Thu, 19 Jun 2025 11:44:43 +0000
Message-ID: <417929.c2987779075@nixpkgs.nixlore.dev>
In-Reply-To: <417929@nixpkgs.nixlore.dev>
References: <417929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417929#issuecomment-2987779075
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked out the branch and ran `nix build .#legacyPackages.aarch64-linux.readest. It failed again with:

```
❯ nix build .#legacyPackages.aarch64-linux.readest
error: builder for '/nix/store/aiix30rb8sw83m3gxal13arvjx2l7b9p-readest-0.9.58.drv' failed with exit code 1;
       last 25 log lines:
       >   ├ chunks/9465-2c497dc1991cc7a1.js        46.8 kB
       >   ├ chunks/e47edf61-99d8dea56045eec6.js    53.2 kB
       >   └ other shared chunks (total)            2.81 kB
       >
       > Route (pages)                                 Size  First Load JS
       > ┌   /_app                                      0 B         199 kB
       > ├ ƒ /api/deepl/translate                       0 B         199 kB
       > ├ ƒ /api/storage/delete                        0 B         199 kB
       > ├ ƒ /api/storage/download                      0 B         199 kB
       > ├ ƒ /api/storage/upload                        0 B         199 kB
       > ├ ƒ /api/sync                                  0 B         199 kB
       > ├ ƒ /api/user/delete                           0 B         199 kB
       > └ ○ /reader/[ids] (6061 ms)                 349 kB         548 kB
       > + First Load JS shared by all               338 kB
       >   ├ chunks/framework-4d214977d9f6b1b8.js   57.5 kB
       >   ├ chunks/main-3c5cd10fa0fca7b6.js        33.9 kB
       >   ├ chunks/pages/_app-587de876567e9bfb.js   105 kB
       >   ├ css/2670fea8e491006b.css                139 kB
       >   └ other shared chunks (total)            2.58 kB
       >
       > ○  (Static)   prerendered as static content
       > ƒ  (Dynamic)  server-rendered on demand
       >
       >        Error failed to build app:
       >     - Target aarch64-unknown-linux-gnu does not exist. Please run `rustup target list` to see the available targets.
       For full logs, run:
         nix log /nix/store/aiix30rb8sw83m3gxal13arvjx2l7b9p-readest-0.9.58.drv
```

At least it's the same error, but it's really weird that we are getting different results.
