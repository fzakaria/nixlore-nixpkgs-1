From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xeus-zmq: 1.3.0 -> 3.1.0
Date: Thu, 01 May 2025 08:49:21 +0000
Message-ID: <389393.c2844400209@nixpkgs.nixlore.dev>
In-Reply-To: <389393@nixpkgs.nixlore.dev>
References: <389393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389393#issuecomment-2844400209
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xeus-cling still works fine. I'd suggest packaging both versions like this:

* `pkgs/by-name/xe/xeus-zmq/common.nix`: basically what you have here, except it accepts `version` and `hash` as arguments
* `pkgs/by-name/xe/xeus-zmq/package.nix`: has a `callPackage` call to `common.nix`, passing the version arguments
* `pkgs/by-name/xe/xeus-zmq_1x/package.nix`: also calls `common.nix` with 1.x version arguments
