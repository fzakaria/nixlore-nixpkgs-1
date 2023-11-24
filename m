From: "piousdeer" <piousdeer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.pano: refresh patch
Date: Fri, 24 Nov 2023 18:26:20 +0000
Message-ID: <269588.c1825981800@nixpkgs.nixlore.dev>
In-Reply-To: <269588@nixpkgs.nixlore.dev>
References: <269588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269588#issuecomment-1825981800
X-GitHub-Login: piousdeer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In JS, modules are imported and executed before any code in the importing file is executed. This should work:
```js
// __nix-prepend-search-paths.js
import GIRepository from 'gi://GIRepository';
GIRepository.Repository.prepend_search_path('@gsound@/lib/girepository-1.0');
GIRepository.Repository.prepend_search_path('@libgda@/lib/girepository-1.0');

// extension.js, before any imports (also in prefs.js perhaps, in case it'll need these libs in a future update)
import './__nix-prepend-search-paths.js';
```
