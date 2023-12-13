From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ensuring correct environment variables for Haskell packages
Date: Wed, 13 Dec 2023 11:46:14 +0000
Message-ID: <273407.c1853768033@nixpkgs.nixlore.dev>
In-Reply-To: <273407@nixpkgs.nixlore.dev>
References: <273407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273407#issuecomment-1853768033
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are now two possible fixes that could be merged:

https://github.com/NixOS/nixpkgs/pull/273757 might still need adaption for ways to consume `PortMidi` other than through `ghcWithPackages`. But it should be way easier to apply the approach to other Haskell modules that suffer from the ALSA plugin path issue.

https://github.com/NixOS/nixpkgs/pull/273955 modifies the environment when the process is already running, so its correct operation might depend on assumptions regarding library data access timings. But it has the advantage of solving the issue more locally, thus being less dependent on how the Haskell module is being used.
