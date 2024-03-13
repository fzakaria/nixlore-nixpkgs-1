From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia.withPackages: fix artifact builds by removing extraneous env-vars
Date: Wed, 13 Mar 2024 07:45:42 +0000
Message-ID: <295531.c1993745944@nixpkgs.nixlore.dev>
In-Reply-To: <295531@nixpkgs.nixlore.dev>
References: <295531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295531#issuecomment-1993745944
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is with `sourceRoot = "."` and `cp -r . $out` in `installPhase`. We shall either extract `src` into a subdirectory, or set `dontUnpack` and do the unpacking/copying ourselves.
