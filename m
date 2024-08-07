From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests: pass thru pkgs when available
Date: Wed, 07 Aug 2024 03:45:07 +0000
Message-ID: <331873.c2272557808@nixpkgs.nixlore.dev>
In-Reply-To: <331873@nixpkgs.nixlore.dev>
References: <331873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331873#issuecomment-2272557808
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you give an example of what's now possible with this?

You can now try building all tests in `pkgsLLVM.nixosTests.boot` and `pkgsLLVM.nixosTests.boot-stage`. Before, the NixOS config would import pkgs itself since that wasn't passed through. Similar `pkgs*` sets in nixpkgs can try building these tests. However, this does not guarantee that these tests will build but at least this doesn't break anything existing. Eventually I will be fixing some of the tests for `pkgsLLVM`.
