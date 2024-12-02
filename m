From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writableDirWrapper: init
Date: Mon, 02 Dec 2024 17:36:35 +0000
Message-ID: <361114.c2512250423@nixpkgs.nixlore.dev>
In-Reply-To: <361114@nixpkgs.nixlore.dev>
References: <361114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361114#issuecomment-2512250423
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm a little surprised that one of the existing wrappers, like [`buildFHSEnv` in particular](https://nixos.org/manual/nixpkgs/unstable/#sec-fhs-environments) don't work for this usecase.

To my knowledge `buildFHSEnv` lives completely within the store, which is obviously read-only. The whole point is to make a *writable* directory (say, in the user's `XDG_DATA_HOME` for apps or in `/var/lib/something` for services) for programs that expect full control over its runtime directory.
