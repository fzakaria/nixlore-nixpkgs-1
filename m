From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: typst-lsp
Date: Tue, 12 Dec 2023 22:25:26 +0000
Message-ID: <273835.c1852910114@nixpkgs.nixlore.dev>
In-Reply-To: <273835@nixpkgs.nixlore.dev>
References: <273835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273835#issuecomment-1852910114
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it fails with Rust 1.74.0 but not 1.73.0.
A bisect gave me the first failing commit as https://github.com/NixOS/nixpkgs/commit/b5ff56aec743b9c83609fc0e26a6c439ee27f0df, which is just a merge commit from master to staging-next that includes the update. The commit before staging-next got merged back into master, https://github.com/NixOS/nixpkgs/commit/c8137317aa204ccef28ee0f78cabaefcc1fdbace, compiles and it uses 1.73.0. Master is definitely using 1.74.0, you can check by adding `passthru.rustPlatform = rustPlatform;` to the package and reading it in a repl.
