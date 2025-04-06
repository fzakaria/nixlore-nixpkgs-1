From: "2hexed" <2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/chromium: simple option to install chromium system-wide
Date: Sun, 06 Apr 2025 11:47:01 +0000
Message-ID: <394028.c2781381888@nixpkgs.nixlore.dev>
In-Reply-To: <394028@nixpkgs.nixlore.dev>
References: <394028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394028#issuecomment-2781381888
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think this approach is flexible enough. I suggest providing separate option for each browser whether configure it, along with a "packages" option that allows users to install multiple browsers.

I can't tell if I understand you correctly but `programs.chromium` option is specifically **only** to manage `chrome`, `chromium` (and their derivatives); similar to [`programs.firefox.enable`](https://search.nixos.org/options?channel=24.11&from=0&size=50&sort=relevance&type=packages&query=programs.firefox.enable) including other browser-related (or browser-specific) options.

I hope I'm interpreting "allows users to install multiple browsers" correctly; because it seems unrelated to `programs.chromium` option, not-so-easy to implement if we really think about it (given that we also need to handle config and other browser-specific/policy-related files).

Besides, if a user really wishes to have multiple web browsers then there are two choices (from what I know),
1. Make use of `programs.<web-browser>.enable` for each browser that they wish to install.
2. We have [`users.users.<name>.packages`](https://search.nixos.org/options?channel=24.11&show=users.users.%3Cname%3E.packages&from=0&size=50&sort=relevance&type=packages&query=users.users.) and [`environment.systemPackages`](https://search.nixos.org/options?channel=24.11&show=environment.systemPackages&from=0&size=50&sort=relevance&type=packages&query=environment.systemPackages)

If not that, users are always allowed to request new modules/packages to be added to nixpkgs and NixOS, eventually someone will end up implementing them :D
