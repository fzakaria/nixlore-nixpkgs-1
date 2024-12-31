From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: fix python build
Date: Tue, 31 Dec 2024 20:00:28 +0000
Message-ID: <369622.c2566686886@nixpkgs.nixlore.dev>
In-Reply-To: <369622@nixpkgs.nixlore.dev>
References: <369622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369622#issuecomment-2566686886
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> just put an override in Ceph to disable the tests for whatever package is bringing it in.

I looked into this, and unfortunately, it looks like `requests-toolbelt` (needed by `cheroot`, which is needed by `cherrypy`) is just the first of many packages in the build closure that need `trustme` for their tests.

Here's a query for this (run against `master` at the time of writing):

`NIXPKGS_REV=0541d0ed73655896748192b66b87777464a90e23; nix why-depends --derivation --all nixpkgs/$NIXPKGS_REV#ceph nixpkgs/$NIXPKGS_REV#ceph.python.pkgs.trustme`
```
$ NIXPKGS_REV=0541d0ed73655896748192b66b87777464a90e23; nix why-depends --derivation --all nixpkgs/$NIXPKGS_REV#ceph nixpkgs/$NIXPKGS_REV#ceph.python.pkgs.trustme
/nix/store/zih47f2z22pggkygkx4wdgai3fx0pg5d-ceph-19.2.0.drv
└───/nix/store/r3fw785alq1wpw5hga1s3ch9hm1ypffc-python3-3.11.11-env.drv
    ├───/nix/store/3f7pid4gzy9mqi6jndflzcyb1xgg2y28-python3.11-cheroot-10.0.1.drv
    │   └───/nix/store/sl2iznl5y1z2yfh2h44c3xdd34kpcmg7-python3.11-requests-toolbelt-1.0.0.drv
    │       └───/nix/store/pizkqfp3cwnapg3h2gh6d06zdk1pmcl0-python3.11-trustme-1.2.0.drv
    ├───/nix/store/g5h8v23jdfkwn183p4h7jph5mpw5m2yz-python3.11-cherrypy-18.10.0.drv
    │   ├───/nix/store/sl2iznl5y1z2yfh2h44c3xdd34kpcmg7-python3.11-requests-toolbelt-1.0.0.drv
    │   └───/nix/store/3f7pid4gzy9mqi6jndflzcyb1xgg2y28-python3.11-cheroot-10.0.1.drv
    ├───/nix/store/v2hp7c3jbszlp0cbqi433nhs3d1rx4yx-python3.11-google-auth-2.36.0.drv
    │   ├───/nix/store/s3qifqr9kbnd5270q9vdy3qkgzq17n8k-python3.11-aiohttp-3.11.9.drv
    │   │   ├───/nix/store/pizkqfp3cwnapg3h2gh6d06zdk1pmcl0-python3.11-trustme-1.2.0.drv
    │   │   ├───/nix/store/vmchjz639nny6ndw3x6ygcl8x7id87ia-python3.11-proxy-py-2.4.8.drv
    │   │   │   └───/nix/store/ld6396vvda7w5458qi3w1m71nqfchkxy-python3.11-httpx-0.27.2.drv
    │   │   │       ├───/nix/store/pizkqfp3cwnapg3h2gh6d06zdk1pmcl0-python3.11-trustme-1.2.0.drv
    │   │   │       ├───/nix/store/5i3ms3705wrklq24j4amr2alrmvn2dbf-python3.11-anyio-4.6.2.drv
    │   │   │       │   ├───/nix/store/pizkqfp3cwnapg3h2gh6d06zdk1pmcl0-python3.11-trustme-1.2.0.drv
    │   │   │       │   └───/nix/store/yr6r0q6gy2rm2pnid66wwljvx92iibfz-python3.11-trio-0.27.0.drv
    │   │   │       │       └───/nix/store/pizkqfp3cwnapg3h2gh6d06zdk1pmcl0-python3.11-trustme-1.2.0.drv
    │   │   │       ├───/nix/store/i2ws729dc1kfvhvqp9l943krwf913iww-python3.11-httpcore-1.0.6.drv
    │   │   │       │   ├───/nix/store/5i3ms3705wrklq24j4amr2alrmvn2dbf-python3.11-anyio-4.6.2.drv
    │   │   │       │   ├───/nix/store/yr6r0q6gy2rm2pnid66wwljvx92iibfz-python3.11-trio-0.27.0.drv
    │   │   │       │   └───/nix/store/ih7spq1p5hsn241xmk5siisj4mn0yfrv-python3.11-pytest-trio-0.8.0.drv
    │   │   │       │       └───/nix/store/yr6r0q6gy2rm2pnid66wwljvx92iibfz-python3.11-trio-0.27.0.drv
    │   │   │       └───/nix/store/ih7spq1p5hsn241xmk5siisj4mn0yfrv-python3.11-pytest-trio-0.8.0.drv
    │   │   └───/nix/store/rrp4f0d81jw2pm247wpqqap7c5dvlz9p-python3.11-aiohappyeyeballs-2.4.4.drv
    │   │       └───/nix/store/fnlky5psacfbdsln6lnvmr087k8ghj3j-python3.11-sphinx-autobuild-2024.09.19.drv
    │   │           ├───/nix/store/ld6396vvda7w5458qi3w1m71nqfchkxy-python3.11-httpx-0.27.2.drv
    │   │           ├───/nix/store/kl8xyd0vwlg4pdpvjcgbv3462pc9sp71-python3.11-watchfiles-0.24.0.drv
    │   │           │   └───/nix/store/5i3ms3705wrklq24j4amr2alrmvn2dbf-python3.11-anyio-4.6.2.drv
    │   │           └───/nix/store/pxyfpcxzszks3k67d0mwyjphcmg1g5al-python3.11-starlette-0.41.2.drv
    │   │               ├───/nix/store/5i3ms3705wrklq24j4amr2alrmvn2dbf-python3.11-anyio-4.6.2.drv
    │   │               ├───/nix/store/ld6396vvda7w5458qi3w1m71nqfchkxy-python3.11-httpx-0.27.2.drv
    │   │               └───/nix/store/yr6r0q6gy2rm2pnid66wwljvx92iibfz-python3.11-trio-0.27.0.drv
    │   ├───/nix/store/6pf0f33zgsslnqfs9mnrl1cbqbv113ia-python3.11-aioresponses-0.7.7.drv
    │   │   └───/nix/store/s3qifqr9kbnd5270q9vdy3qkgzq17n8k-python3.11-aiohttp-3.11.9.drv
    │   └───/nix/store/7pym8c2ls7fwg1qaca8rsw5981phm8px-python3.11-oauth2client-4.1.3.drv
    │       └───/nix/store/r7r08p4ygv5yps0snf5wdys3nijbd7xs-python3.11-httplib2-0.22.0.drv
    │           └───/nix/store/g7sx4zymnyfkcsfck7ir5lid5f9hda9i-python3.11-pytest-randomly-3.13.0.drv
    │               └───/nix/store/x2d2wirpgybbwk089cyc5zynngp0iv4f-python3.11-factory-boy-3.3.1.drv
    │                   └───/nix/store/xb1f9ihxyfhpdnd54yf2w6x9gw7j0xg3-python3.11-django-4.2.17.drv
    │                       ├───/nix/store/cgihi5442ship5m0nc2r21gnwkn02h1g-python3.11-selenium-4.25.0.drv
    │                       │   ├───/nix/store/1hh5s08lyrvrq02aak2f7r4j5wx42f87-python3.11-trio-websocket-0.11.1.drv
    │                       │   │   ├───/nix/store/pizkqfp3cwnapg3h2gh6d06zdk1pmcl0-python3.11-trustme-1.2.0.drv
    │                       │   │   ├───/nix/store/yr6r0q6gy2rm2pnid66wwljvx92iibfz-python3.11-trio-0.27.0.drv
    │                       │   │   └───/nix/store/ih7spq1p5hsn241xmk5siisj4mn0yfrv-python3.11-pytest-trio-0.8.0.drv
    │                       │   ├───/nix/store/yr6r0q6gy2rm2pnid66wwljvx92iibfz-python3.11-trio-0.27.0.drv
    │                       │   └───/nix/store/ih7spq1p5hsn241xmk5siisj4mn0yfrv-python3.11-pytest-trio-0.8.0.drv
    │                       └───/nix/store/g8c1psyzjcaby241350dh8ywr4z810cy-python3.11-geoip2-4.8.0.drv
    │                           ├───/nix/store/s3qifqr9kbnd5270q9vdy3qkgzq17n8k-python3.11-aiohttp-3.11.9.drv
    │                           └───/nix/store/hiy46gzcsfaiqaqz4li9g3zcfd62b1xb-python3.11-mocket-3.13.0.drv
    │                               ├───/nix/store/ld6396vvda7w5458qi3w1m71nqfchkxy-python3.11-httpx-0.27.2.drv
    │                               ├───/nix/store/s3qifqr9kbnd5270q9vdy3qkgzq17n8k-python3.11-aiohttp-3.11.9.drv
    │                               ├───/nix/store/akc8cgbcms4g0gnvw42nbdv09vpj8ch4-python3.11-pook-1.4.3.drv
    │                               │   └───/nix/store/s3qifqr9kbnd5270q9vdy3qkgzq17n8k-python3.11-aiohttp-3.11.9.drv
    │                               └───/nix/store/ih41x40x2palfkm3429ycryb8imp3yzm-python3.11-fastapi-0.115.6.drv
    │                                   └───/nix/store/pxyfpcxzszks3k67d0mwyjphcmg1g5al-python3.11-starlette-0.41.2.drv
    └───/nix/store/5d2ism97wl1g48ng5q1vx84zc4x3jygw-python3.11-kubernetes-18.20.0.drv
        └───/nix/store/v2hp7c3jbszlp0cbqi433nhs3d1rx4yx-python3.11-google-auth-2.36.0.drv
```
I played around with this a bit, trying to find the minimal set of disabling checks required to drop `trustme` from the build closure. Here's what I found:

- `requests-toolbelt`
- `aiohttp`
- `trio-websocket`
- `anyio`
- `httpx`
- `trio`

I personally prefer the change I've already implemented in this PR, but I'm happy to change it if folks prefer. @emilazy, what do you think?

> The C++ failures could be GCC 14‐related, maybe. There might be upstream patches to pull down.

I briefly skimmed upstream's repo and didn't see any changes to the relevant functions in the build errors. I didn't look very hard, though. Do we need to address that to get this PR to land, or would it be OK to investigate that in a followup PR?
