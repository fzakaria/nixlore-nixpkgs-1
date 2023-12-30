From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oatmeal: init at 0.12.3
Date: Sat, 30 Dec 2023 16:10:38 +0000
Message-ID: <277622.c1872556955@nixpkgs.nixlore.dev>
In-Reply-To: <277622@nixpkgs.nixlore.dev>
References: <277622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277622#issuecomment-1872556955
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dustinblackman, I've made some changes based on your branch to make `oatmeal` build from source on `nixpkgs`. It's on [this branch](https://github.com/onemoresuza/nixpkgs/commit/8596b022ba020ec6b1c2a0a4454fa72fd890bea3).

I've had to patch the `build.rs` file to remove network access from within the build process, since the nix sandbox does not allow it; thus, both the themes and the syntaxes are now downloaded by nix.
