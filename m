From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/alist: init
Date: Thu, 14 Nov 2024 16:02:01 +0000
Message-ID: <355716.rc1842481665@nixpkgs.nixlore.dev>
In-Reply-To: <355716.patch.bf5eb535c367@nixpkgs.nixlore.dev>
References: <355716@nixpkgs.nixlore.dev> <355716.patch.bf5eb535c367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355716#discussion_r1842481665
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/alist.nix b/nixos/tests/alist.nix
> @@ -0,0 +1,110 @@
> [...]
> +  testScript = ''
> +    import json
> +
> +    machine.wait_for_unit("alist.service")
> +    machine.wait_for_open_port(5244)
> +    machine.wait_for_open_port(5245)
> +
> +    # Ping

Nit: these can different smaller tests can be instead placed under subtests, which makes logging cleaner

```python
with subtest("Ping"):
  ...
```
