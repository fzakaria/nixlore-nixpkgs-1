From: "kuruczgy" <kuruczgy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lixVersions.lix_2_91: init
Date: Mon, 19 Aug 2024 21:49:47 +0000
Message-ID: <334269.c2297518441@nixpkgs.nixlore.dev>
In-Reply-To: <334269@nixpkgs.nixlore.dev>
References: <334269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334269#issuecomment-2297518441
X-GitHub-Login: kuruczgy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(@lf-  told me to report this here)

Cross compiling lix in nixpkgs unstable is failing for me:
`mkdir: cannot create directory '/nix-support': Permission denied`

The `mkdir -p $doc/nix-support` command in the `postInstall` hook does not seem to take into account that the `doc` output is not being built on cross.
