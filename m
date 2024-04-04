From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add the conda package manager
Date: Thu, 04 Apr 2024 02:39:43 +0000
Message-ID: <296461.rc1550791480@nixpkgs.nixlore.dev>
In-Reply-To: <296461.rc1550191779@nixpkgs.nixlore.dev>
References: <296461@nixpkgs.nixlore.dev> <296461.rc1550191779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296461#discussion_r1550791480
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libsolv-with-conda/package.nix b/pkgs/by-name/li/libsolv-with-conda/package.nix

Doing `libsolv-with-conda = libsolv.override { ... }` from `all-packages.nix` would work. The only difference is that the `.override` interface. With the current approach you can do `libsolv-with-conda.override (old: { libsolv = old.libsolv.override { withConda = false; }; })`, whereas if you put it in `all-packages.nix` you could do `libsolv-with-conda.override { withConda = false; }`.

I think the latter would be better, but I don't think it's that important for now, either seems fine to me.
