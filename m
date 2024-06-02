From: "cottand" <cottand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad, nomad_1_7, nomad_1_8: build with buildGo122Module
Date: Sun, 02 Jun 2024 14:40:48 +0000
Message-ID: <316635.c2143882685@nixpkgs.nixlore.dev>
In-Reply-To: <316635@nixpkgs.nixlore.dev>
References: <316635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316635#issuecomment-2143882685
X-GitHub-Login: cottand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaghavSood see [this comment](https://github.com/NixOS/nixpkgs/blob/9891239de07819f1c1399f83090a9cd4aaf0cec3/pkgs/applications/networking/cluster/nomad/default.nix#L50) in the file:
>  Nomad (...) is unsupported on Go versions that it did not ship with. Due to historic bugs when compiled with different versions we pin Go for all versions. Upstream partially documents used Go versions here
   https://github.com/hashicorp/nomad/blob/master/contributing/golang.md

Autobumping has caused problems in the past, so I would prefer to pin it. That being said, it is as bad to not bump manually if upstream does bump, so we definitely need to do a better job at looking out for Go upgrades when approving PRs!
