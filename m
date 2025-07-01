From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fluidd: add support for base url
Date: Tue, 01 Jul 2025 19:20:36 +0000
Message-ID: <416850.c3025238784@nixpkgs.nixlore.dev>
In-Reply-To: <416850@nixpkgs.nixlore.dev>
References: <416850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416850#issuecomment-3025238784
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned on Matrix, the justifications are as follows:
1. This is software for controlling manufacturing equipment - it should never be exposed to the public internet.
2. Support for this has been added by Fluidd: [#1206](https://github.com/fluidd-core/fluidd/issues/1206)
3. While it is possible to perform this with DNS and different subdomains on a network, serving the printer at a subpath is a valid solution for print farms or say, hackerspaces. In fact, it looks to me as if the nginx configuration for Moonraker should actually exist in that service, such that many printers could be accessed from a single Fluidd instance if the users desired.
