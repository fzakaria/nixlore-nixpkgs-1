From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luarocks-packages-updater runs into rate limits
Date: Wed, 09 Oct 2024 13:31:55 +0000
Message-ID: <347478.c2402360679@nixpkgs.nixlore.dev>
In-Reply-To: <347478@nixpkgs.nixlore.dev>
References: <347478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347478#issuecomment-2402360679
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got further by running the updater script with `NIX_CURL_FLAG="--netrc-file = /path/to/a/netrc" which contains a scoped personal access token for public repos.

It looks like this is picked up by `nix flake prefetch`.

However there still seem to be some issues with error handling and/or faulty/broken/regressed lines in the `.csv`, causing the process to be quite painful.
