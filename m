From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: remove `http-parser`
Date: Fri, 13 Dec 2024 04:49:19 +0000
Message-ID: <317263.c2540546068@nixpkgs.nixlore.dev>
In-Reply-To: <317263@nixpkgs.nixlore.dev>
References: <317263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317263#issuecomment-2540546068
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* nodejs's usage of http-parser is now optional, afaict: https://github.com/nodejs/node/issues/31441
* `purple-matrix` is now deprecated and could probably be dropped, assuming nothing in-tree needs it: https://github.com/matrix-org/purple-matrix?tab=readme-ov-file#update-20220411
* `zammad` uses a Gem called `http-parser`, which doesn't use the `http-parser` package
* `python3Packages.bjoern` uses a vendored `http-parser`, which is even more worrying.
* In `slurm`, `http-parser` is technically optional, but a component cannot be built without it: https://slurm.schedmd.com/quickstart_admin.html#prereqs
