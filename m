From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/chromium: Make programs.chromium.enable install chromium
Date: Thu, 15 Aug 2024 00:12:33 +0000
Message-ID: <333240.c2290112770@nixpkgs.nixlore.dev>
In-Reply-To: <333240@nixpkgs.nixlore.dev>
References: <333240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333240#issuecomment-2290112770
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly seeing how this is causing unintended behavior in various configs I'm strongly in favor of reverting the original change for now. See https://github.com/danth/stylix/issues/500, https://github.com/NixOS/nixpkgs/issues/334008 and my reasoning in https://github.com/NixOS/nixpkgs/pull/333685.

The namespacing in `programs.chromium` for just configuring a policy might be a bit unfitting but this clearly needs more thought for design.

@emilylange and I currently maintain the `chromium` package. As this module doesn't have specific maintainers I feel like this falls in my responsibility at least. I'll submit a revert pull request and come up with some longer term solutions in a bit.
