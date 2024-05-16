From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tijolo: 0.7.4 -> 0.8.1
Date: Thu, 16 May 2024 10:26:58 +0000
Message-ID: <305496.rc1603088151@nixpkgs.nixlore.dev>
In-Reply-To: <305496.patch.7f8cabbce81f@nixpkgs.nixlore.dev>
References: <305496@nixpkgs.nixlore.dev> <305496.patch.7f8cabbce81f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305496#discussion_r1603088151
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/tijolo/make.patch b/pkgs/applications/editors/tijolo/make.patch
> @@ -0,0 +1,15 @@
> [...]
> + 	shards build --release -Dpreview_mt $(CR_FLAGS) -s
> + 
> + configure:
> +-	shards install
> +-	./bin/gi-crystal
> ++	mkdir bin/
> ++	cd lib/gi-crystal && shards build -Dpreview_mt --release --no-debug
> ++	cd ../..

I think each line in a Make target is run by a separate shell, so this "cd ../.." is basically a NOP.
