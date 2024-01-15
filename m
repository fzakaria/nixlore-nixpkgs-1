From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchurl: reliable downloads for large blobs (e.g. 4GiB)
Date: Mon, 15 Jan 2024 17:01:10 +0000
Message-ID: <281101.c1892522507@nixpkgs.nixlore.dev>
In-Reply-To: <281101@nixpkgs.nixlore.dev>
References: <281101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281101#issuecomment-1892522507
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RE: `cudaPackages.cudatoolkit`

Our CI manages to build the package "most of the time": https://hercules-ci.com/accounts/github/SomeoneSerge/derivations/%2Fnix%2Fstore%2F50i0y2j5qn7xmdfmp25wc0jc4g9f3hyq-cudatoolkit-11.8.0.drv/log?via-job=4d7192ac-39be-41dd-bf8a-cfe1e2be638f/. This is influenced by the local network's reliability and by whatever's happening on nvidia side, and this is mostly specific to large packages (`cudaPackages_11.cudatoolkit.src` is 4.1G).

Do you get the same effective bandwidth with curl and axel? Can you achieve the same results by passing `curlOpts` to `fetchurl`? I won't be surprised to learn nvidia sets timeouts on the downloads.

Using something custom like `axel` in the general case is undesirable because it likely makes for a longer/messier bootstrap chain, but in case of `cudaPackages.cudatoolkit` we could make an exception because

1. `cudaPackages.cudatoolkit` is deprecated in favour of `cudaPackages\.(lib|cuda)_.*`
2. `cudaPackages.cudatoolkit` closure is a horror show (x11, pulse, qt, etc) anyway

This somehow motivates me to open https://github.com/NixOS/nixpkgs/issues/281175
