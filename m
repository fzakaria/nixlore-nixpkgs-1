From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhd: fix for python module failing to install
Date: Fri, 26 Apr 2024 08:39:53 +0000
Message-ID: <306273.r2024439205@nixpkgs.nixlore.dev>
In-Reply-To: <306273@nixpkgs.nixlore.dev>
References: <306273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306273#pullrequestreview-2024439205
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hello @systemofapwne ! Thanks for debugging this issue, and attempting to solve it. Also, welcome to Nixpkgs.

> It rewrites upstreams derived installation path for the python module (`/nix/store/-uhd/../-python-3.XY-env/lib/python-3.XY/site-packages` -> `/nix/store/-uhd/lib/python-3.XY/site-packages`) to avoid permission problems.

I read upstream's CMake files to get some context for your patch, and I think that now, since we have a better understanding of how they work, we can suggest to them a fix that will be acceptable by them as well.

My main comment is below. In general, I dislike using such patches, as they are easy to become inapplicable when versions are bumped. I also read upstream's source code for their `master` branch, vs the `v4.6.0.0` tag, and I'm afraid your patch will become a maintenance burden on the next uhd release, or the releases afterwards.

Additionally, I think that if this `enablePythonApi` feature will be properly fixed, we can set it to `true` by default, so that we will be forced to test that it works on every release of `uhd`.
