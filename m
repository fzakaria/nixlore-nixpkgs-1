From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.js2py: mark insecure
Date: Wed, 16 Oct 2024 02:28:29 +0000
Message-ID: <348943.c2415596590@nixpkgs.nixlore.dev>
In-Reply-To: <348943@nixpkgs.nixlore.dev>
References: <348943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348943#issuecomment-2415596590
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, that’s fun…

```
54 packages removed:
cassandra (†3.0.28) cassandra (†3.11.12) cassandra (†4.1.7) checkov (†3.2.266) python3.11-aiohomekit (†3.2.3) python3.11-amarna (†0.1.5) python3.11-ansible-compat (†24.9.1) python3.11-ansible-core (†2.17.4) python3.11-ansible-kernel (†1.0.0) python3.11-ansible-runner (†2.4.0) python3.11-ansible-vault-rw (†2.1.0) python3.11-awswrangler (†3.9.1) python3.11-bc-python-hcl2 (†0.4.2) python3.11-beancount-black (†1.0.5) python3.11-beancount-parser (†1.2.3) python3.11-beanhub-cli (†1.4.1) python3.11-beanhub-import (†1.0.3) python3.11-canmatrix (†1.0) python3.11-canopen (†2.3.0) python3.11-cassandra-driver (†3.29.1) python3.11-commentjson (†0.9.0) python3.11-dissect-cobaltstrike (†1.2.0) python3.11-django-js-reverse (†0.10.1-b1) python3.11-dragonfly (†0.35.0) python3.11-extract-msg (†0.50.1) python3.11-flake8-bugbear (†24.8.19) python3.11-gremlinpython (†3.7.1) python3.11-hypothesmith (†0.3.3) python3.11-ifcopenshell (†0.7.10) python3.11-js2py (†0.74) python3.11-jupysql (†0.10.13) python3.11-langchain (†0.3.1) python3.11-langchain-azure-dynamic-sessions (†0.2.0) python3.11-langchain-community (†0.3.1) python3.11-langchain-huggingface (†0.1.0) python3.11-langchain-mongodb (†0.2.0) python3.11-langchain-openai (†0.2.1) python3.11-lark (†1.1.9) python3.11-ldfparser (†0.25.0) python3.11-molecule (†24.9.0) python3.11-outlines (†0.0.46) python3.11-pycep-parser (†0.4.2) python3.11-pyocd (†0.36.0) python3.11-pyocd-pemicro (†1.1.5) python3.11-pytest-ansible (†24.9.0) python3.11-pytest-testinfra (†10.1.1) python3.11-python-hcl2 (†5.0.0) python3.11-python-ndn (†0.4.1) python3.11-pyzx (†0.8.0) python3.11-radish-bdd (†0.17.1) python3.11-resolvelib (†1.0.1) python3.11-rtfde (†0.1.2) python3.11-spsdk (†2.2.1) python3.11-tandoor-recipes (†1.5.19)
```

Looks like `python3Packages.lark` is predominantly to blame:

```
/nix/store/2wx36abf6im6flx2jrnb7npaglq4m6xm-cassandra-4.1.7.drv
└───/nix/store/wm8w1m4vg6bax8adigpjr64aywzxjyl5-python3.11-cassandra-driver-3.29.1.drv
    └───/nix/store/ba27rsmbz4qbiqbb3p9dnjgi24bil45a-python3.11-gremlinpython-3.7.1.drv
        └───/nix/store/70ibwl5iqz0lp4xh54rb60n5ig4l4v5k-python3.11-radish-bdd-0.17.1.drv
            └───/nix/store/vi31cjvmm6q7y38f1ha5a3nvhbb10bsl-python3.11-lark-1.1.9.drv
                └───/nix/store/100pmiak2sd3ilx1hwasf3gvzzhhm8bw-python3.11-js2py-0.74.drv
```

```
/nix/store/ss01bga6ivdbgwb5a5iyij3ik0glcs9h-python3.11-langchain-0.3.1.drv
└───/nix/store/vi31cjvmm6q7y38f1ha5a3nvhbb10bsl-python3.11-lark-1.1.9.drv
    └───/nix/store/100pmiak2sd3ilx1hwasf3gvzzhhm8bw-python3.11-js2py-0.74.drv
```

```
/nix/store/ax3z7mkrf8rjv88p342lk39a2nb4a7xc-python3.11-beanhub-cli-1.4.1.drv
└───/nix/store/jcr1sral909pxwq5i7s0laf18hzl7z6p-python3.11-beancount-parser-1.2.3.drv
    └───/nix/store/vi31cjvmm6q7y38f1ha5a3nvhbb10bsl-python3.11-lark-1.1.9.drv
        └───/nix/store/100pmiak2sd3ilx1hwasf3gvzzhhm8bw-python3.11-js2py-0.74.drv
```

```
/nix/store/2calla3zwx8vbyk8a7pwx1w7vil0zdjz-python3.11-flake8-bugbear-24.8.19.drv
└───/nix/store/gi99qhzhqg34b8gdgix8rpb2gffd3zgh-python3.11-hypothesmith-0.3.3.drv
    └───/nix/store/vi31cjvmm6q7y38f1ha5a3nvhbb10bsl-python3.11-lark-1.1.9.drv
        └───/nix/store/100pmiak2sd3ilx1hwasf3gvzzhhm8bw-python3.11-js2py-0.74.drv
```

It’s only used for tests. Could you strip out the dependency and just do `doCheck = false;` there? The other users, `python3Packages.{pyjsparser,django-js-reverse,jupysql}`, also only use them for tests, but it doesn’t seem like they break nearly as many packages – if we handle `python3Packages.lark` then I think we could backport this to 24.05 and perhaps you could remove all the other references and the package itself in another PR to `master` if you felt like it.
