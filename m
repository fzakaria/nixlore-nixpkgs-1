From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: add missing env variables for build scripts
Date: Mon, 07 Jul 2025 19:49:59 +0000
Message-ID: <401965.c3046347474@nixpkgs.nixlore.dev>
In-Reply-To: <401965@nixpkgs.nixlore.dev>
References: <401965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401965#issuecomment-3046347474
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears the logic for building the environment variables is wrong as it generates invalid environment variable names. E.g. for curl-sys-0.4.79+curl-8.12.0:

```
export DEP_CURL_INCLUDE="/nix/store/wznrhnlrvamvihizpnizjfh5hs55z98n-curl-8.14.1-dev/include"
export DEP_CURL_0_4_79_CURL-8_12_0_INCLUDE="/nix/store/wznrhnlrvamvihizpnizjfh5hs55z98n-curl-8.14.1-dev/include"
```

Thanks to `set -e` this will fail any build pulling this in when sourcing the `env` file.
