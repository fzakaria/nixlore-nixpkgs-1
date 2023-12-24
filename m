From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/53] home-assistant: 2023.11.3 -> 2023.12.0
Date: Sun, 24 Dec 2023 11:26:50 +0000
Message-ID: <272576.c1868494427@nixpkgs.nixlore.dev>
In-Reply-To: <272576@nixpkgs.nixlore.dev>
References: <272576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272576#issuecomment-1868494427
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> a) The decision now is between propagating matter into all those components to fix the tests, but make most home-assistant installs rely implicitly on `openssl_1_1` due to inclusion of `python-matter-server`.
> 
> Everyone would have to include something like the following snippet:
> 
> ```nix
> {
>   nixpkgs.config.permittedInsecurePackages = [
>     "openssl-1.1.1w"
>   ];
> }
> ```
> 
> b) Or we break these tests for a long time, because the CSA-IOTs SDK relies on Ubuntu 20.04 for its builds, which only provide OpenSSL 1.1, and will only go EOL in 2025.
> 
> I have a slight preference towards choice a. Luckily we are still caching things that depend on OpenSSL 1.1 right now, but that may change at some point down the road.

Just stumbled into this, my config fails to build because it complains about openssl being insecure. What is the recommended solution? Was there any choice on which of these options to take? I suspect more people might trip over this, maybe linking a solution here or somewhere more visible would be a good idea
