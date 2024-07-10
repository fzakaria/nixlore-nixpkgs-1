From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] SDL1: drop; update SDL_{image,mixer,net,ttf}
Date: Wed, 10 Jul 2024 13:40:33 +0000
Message-ID: <274836.c2220540258@nixpkgs.nixlore.dev>
In-Reply-To: <274836@nixpkgs.nixlore.dev>
References: <274836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274836#issuecomment-2220540258
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i reran with `-j1`, and read through the non-empty failed logs that don't fail on hydra:


### unrelated:

* _64gram: `Hunk #1 failed`
* bitwarden-desktop: `_logHook: command not found`
* collision: `impure path /homeless-shelter/.cache/crystal/nix-store-dn5ck1qs500ywzd6wyyg4lmk042yy59c-crystal-1.11.2-lib-crystal-ecr-process.cr/macro_run used in link`
* freefilesync: `assertion failed: static_assert(CURL_LAST == CURLE_TOO_LARGE + 1);`
* onboard: `ModuleNotFoundError: No module named 'distutils'`
* python311Packages.albumentations: `albucore not installed`

### failed due to the nix-portable bwrap or /tmp being on a raid5:

* anki: [`test_create_open failed`](https://gist.github.com/pbsbot/720f24868050492b17b7c5cc84bdc8d2), assumes `/attachroot.anki2` isn't writeable
* opustags: [`fail: opening a device as a partial file should fail`](https://gist.github.com/pbsbot/99ccf221a0736b9a5dfa1512464a60c4)

### SDL related:

[full logs](https://gist.github.com/pbsbot/2386fd39a69e4fa4f2e0c477bcfcb150)

* hheretic: 
    ```
    ./configure: line 5607: syntax error near unexpected token `SDL,'
    ./configure: line 5607: `    PKG_CHECK_MODULES(SDL, sdl >= $min_sdl_version,'
    ```

* hhexen: 

    ```
    ./configure: line 5676: syntax error near unexpected token `SDL,'
    ./configure: line 5676: `    PKG_CHECK_MODULES(SDL, sdl >= $min_sdl_version,'

* powermanga:

    ```
    ./configure: line 5413: syntax error near unexpected token `SDL,'
    ./configure: line 5413: `    PKG_CHECK_MODULES(SDL, sdl >= $min_sdl_version,' 
    ```
