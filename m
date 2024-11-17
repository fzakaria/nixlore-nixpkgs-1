From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ts_query_ls: init at 1.0.1
Date: Sun, 17 Nov 2024 01:19:42 +0000
Message-ID: <350834.rc1845269089@nixpkgs.nixlore.dev>
In-Reply-To: <350834.r2440833080@nixpkgs.nixlore.dev>
References: <350834@nixpkgs.nixlore.dev> <350834.r2440833080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350834#discussion_r1845269089
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ts/ts_query_ls/Cargo.lock b/pkgs/by-name/ts/ts_query_ls/Cargo.lock

With the recent addition of #349360, you no longer need to vendor the Cargo.lock file if the package uses a git dependency (which I believe is the only reason here). If you rebase such that you have this commit, you can set useFetchCargoVendor = true; and use cargoHash as is normally used otherwise.
