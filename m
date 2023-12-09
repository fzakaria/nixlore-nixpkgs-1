From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/53] home-assistant: 2023.11.3 -> 2023.12.0
Date: Sat, 09 Dec 2023 04:09:14 +0000
Message-ID: <272576.c1848218778@nixpkgs.nixlore.dev>
In-Reply-To: <272576@nixpkgs.nixlore.dev>
References: <272576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272576#issuecomment-1848218778
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a) The decision now is between propagating matter into all those components to fix the tests, but make most home-assistant installs rely implicitly on `openssl_1_1` due to inclusion of `python-matter-server`.

Everyone would have to include something like the following snippet:

```nix
{
  nixpkgs.config.permittedInsecurePackages = [
    "openssl-1.1.1w"
  ];
}
```

b) Or we break these tests for a long time, because the CSA-IOTs SDK relies on Ubuntu 20.04 for its builds, which only provide OpenSSL 1.1, and will only go EOL in 2025.

I have a slight preference towards choice a. Luckily we are still caching things that depend on OpenSSL 1.1 right now, but that may change at some point down the road.
