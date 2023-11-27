From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homepage-dashboard: 0.7.4 -> 0.8.2
Date: Mon, 27 Nov 2023 19:10:55 +0000
Message-ID: <269962.r1751178703@nixpkgs.nixlore.dev>
In-Reply-To: <269962@nixpkgs.nixlore.dev>
References: <269962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269962#pullrequestreview-1751178703
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Reviewed points

  1 package failed to build:

- homepage-dashboard

- [X] package name fits guidelines
- [X] package version fits guidelines
- [ ] package builds on x86_64-linux
- [ ] executables tested on x86_64-linux
- [ ] all depending packages build

# Comments

1. There's a hash mismatch on the `fetchFromGitHub` functions as per the given
   error:
   ```console
   [user@hostname:~/nixpkgs]$ nixpkgs-review rev --print-result HEAD
   #...
   error: hash mismatch in fixed-output derivation '/nix/store/5wa15fjwwampw53sj35aqpr278y6dggy-source.drv':
         specified: sha256-kHHqt/CnO0B/tPp9TfZGiqLL72kVycAjwEVItlNYREk=
            got:    sha256-JhvtGkg59vt4GIkpRnf3ipgenUoki7iM43GFM51VmaI=
   #...
   ```
   Running `nix-prefetch-git` also returns that same hash:
   ```console
   [user@hostname:~/nixpkgs]$ nix-prefetch-git --url https://github.com/gethomepage/homepage.git --rev v0.8.2
   #...
   {
	"url": "https://github.com/gethomepage/homepage.git",
	"rev": "a3fcc3ef51f27c8cffa8d8d6a97dc76d39e62b89",
	"date": "2023-11-25T10:48:40-08:00",
	"path": "/nix/store/c7xsjikm4pz69z47zcwsyracm9rixy4j-homepage",
	"sha256": "18lranfk71biwf6bi2r49afix64ayxvlcac931wgpxir90dfs6r6",
	"hash": "sha256-JhvtGkg59vt4GIkpRnf3ipgenUoki7iM43GFM51VmaI=", # <- The hash
	"fetchLFS": false,
	"fetchSubmodules": false,
	"deepClone": false,
	"leaveDotGit": false
	}

   ```
