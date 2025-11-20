From: "budimanjojo" <budimanjojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/man-db: set `preferLocalBuild = true`
Date: Thu, 20 Nov 2025 10:23:07 +0000
Message-ID: <366991.c3557105657@nixpkgs.nixlore.dev>
In-Reply-To: <366991@nixpkgs.nixlore.dev>
References: <366991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366991#issuecomment-3557105657
X-GitHub-Login: budimanjojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I found the problem by not outputting the `mandb -C man.conf -psc` build command to `/dev/null` and it's a permission issues (https://github.com/budimanjojo/nix-config/actions/runs/19533260091/job/55921249554). Not sure if `preferLocalBuild` means I need to have access to `/var/cache/man` directory.
