From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-security: 5.6.1 -> 5.6.2
Date: Sun, 18 May 2025 08:03:45 +0000
Message-ID: <407518.c2888843049@nixpkgs.nixlore.dev>
In-Reply-To: <407518@nixpkgs.nixlore.dev>
References: <407518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407518#issuecomment-2888843049
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dived into the rabbit hole:
1. `mozjpeg` hasn't been updated since 2021. The newest commit from 2023 fixes the build on darwin but no new release was put forward (https://github.com/imagemin/mozjpeg-bin/issues/64 https://github.com/imagemin/mozjpeg-bin/issues/81) 
2. When manually editing pgadmins `yarn.lock` file to point to the new release (and updating a couple other dependencies due to that) it fails because it cannot find its own vendor directory
3. When manually fetching the vendor dir and coping it to where the build script expects it and doing some weird stuff to `yarnConfigHook` it fails with a bunch of cmake errors because it cannot find libraries (which are present and included in `buildInputs`). 
4. Also, for some reason, OptiPng now fails, too in the build process

To sum it up: That seems like a heck lot of work to make this work with a restricted sandbox on darwin

If you want to dive in yourself, here is my WIP: https://github.com/gador/nixpkgs/tree/pgadmin-relaxed-sandbox

Edit: Ok. This was easier than anticipated. I'll open a PR
