From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pynitrokey: unpin cryptography, nitrokey-app2: 2.1.5 -> 2.2.2, fix qt somewhat
Date: Fri, 03 May 2024 16:46:49 +0000
Message-ID: <304110.r2038614456@nixpkgs.nixlore.dev>
In-Reply-To: <304110@nixpkgs.nixlore.dev>
References: <304110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304110#pullrequestreview-2038614456
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be a problem with spsdk:

```console
$ ./results/pynitrokey/bin/nitropy list
Command line tool to interact with Nitrokey devices 0.4.45
:: 'Nitrokey FIDO2' keys
:: 'Nitrokey Start' keys:
:: 'Nitrokey 3' keys
Critical error:
An unhandled exception occurred
	Exception encountered: ImportError("cannot import name 'StatusCode' from 'spsdk.mboot' (/nix/store/6wjgwmr7qbkppxiy89d5v6hw97dj1f4b-python3.11-spsdk-2.1.1/lib/python3.11/site-packages/spsdk/mboot/__init__.py)")
```

`StatusCode` is defined in spsdk/mboot/error_codes.py so I'm not sure what the problem is.
