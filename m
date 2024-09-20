From: "eboskma" <eboskma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coredns: run go mod tidy in modBuildPhase
Date: Fri, 20 Sep 2024 12:48:35 +0000
Message-ID: <310159.c2363661219@nixpkgs.nixlore.dev>
In-Reply-To: <310159@nixpkgs.nixlore.dev>
References: <310159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310159#issuecomment-2363661219
X-GitHub-Login: eboskma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the Go documentation:


> go mod tidy ensures that the go.mod file matches the source code in the module. It adds any missing module requirements necessary to build the current module’s packages and dependencies, and it removes requirements on modules that don’t provide any relevant packages. It also adds any missing entries to go.sum and removes unnecessary entries.


This makes sure go.mod contains all necessary dependencies so everything is pulled in for the modules derivation at eval time, when nix still has network access.
