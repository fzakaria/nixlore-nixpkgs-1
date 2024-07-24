From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Wed, 24 Jul 2024 01:53:55 +0000
Message-ID: <318226.rc1689008785@nixpkgs.nixlore.dev>
In-Reply-To: <318226.rc1688989180@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev> <318226.rc1688989180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#discussion_r1689008785
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh

strictDeps is not the default. i considered conditioning on strictDeps but it seemed better to just get the paths correct. using CMAKE_PREFIX_PATH is wrong both with and without strictDeps as cmake will pull executables from the there before it searches in PATH.
