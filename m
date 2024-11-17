From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx: upgrade pcre to pcre2
Date: Sun, 17 Nov 2024 09:36:46 +0000
Message-ID: <355989.c2481081245@nixpkgs.nixlore.dev>
In-Reply-To: <355989@nixpkgs.nixlore.dev>
References: <355989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355989#issuecomment-2481081245
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 355989`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- openresty
- openresty.doc

  :white_check_mark: 17 packages built:

- angie
- angie.doc
- angieQuic
- angieQuic.doc
- devpi-client
- devpi-client.dist
- devpi-server
- devpi-server.dist
- nginx (nginxStable)
- nginx.doc (nginxStable.doc)
- nginxMainline
- nginxMainline.doc
- nginxQuic
- nginxQuic.doc
- nginxShibboleth
- nginxShibboleth.doc
- tests.testers.lycheeLinkCheck.network

Looks like this breaks OpenResty:
```
./configure: error: the HTTP rewrite module requires the PCRE library.
```
We can probably backport the upstream fix. (Or just bump to 1.27?)
