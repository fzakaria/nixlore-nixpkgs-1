From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build-support, nuget-to-json: `--netrc` passed to curl and no .netrc in $HOME causing fetch-deps failure
Date: Wed, 12 Mar 2025 17:19:36 +0000
Message-ID: <389194.c2718591739@nixpkgs.nixlore.dev>
In-Reply-To: <389194@nixpkgs.nixlore.dev>
References: <389194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389194#issuecomment-2718591739
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~This `--netrc` flag was added initially on https://github.com/NixOS/nixpkgs/pull/193033 by @corngood.
Quickly skimming through it I haven't found a reason for that flag to be there. I assume it's because we run part of the build steps in `fetch-deps` which might set up a `.netrc` file with credentials for private nuget repos.~~
This flag was initially added on https://github.com/NixOS/nixpkgs/pull/181236 to support private repos.

As @gepbird mentioned, that curl bump is most likely the reason for this failing, since now non-existent `--netrc` files are not silently ignored anymore.
We'll probably need to check if the netrc file exists and conditionally add that flag.
