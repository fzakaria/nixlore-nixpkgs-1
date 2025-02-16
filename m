From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support: add new hooks
Date: Sun, 16 Feb 2025 15:07:38 +0000
Message-ID: <370869.c2661473031@nixpkgs.nixlore.dev>
In-Reply-To: <370869@nixpkgs.nixlore.dev>
References: <370869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370869#issuecomment-2661473031
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
> preCheck = ''
>   export HOME="$NIX_BUILD_TOP/.home"
> '';

Please use something other than `$NIX_BUILD_TOP`, because it breaks under nix-shell and with the `keepBuildTree` setup hook. See https://github.com/NixOS/nixpkgs/issues/189691.
