From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makeFontsConf: refactor for readibility
Date: Tue, 26 Mar 2024 21:42:41 +0000
Message-ID: <299220.c2021524344@nixpkgs.nixlore.dev>
In-Reply-To: <299220@nixpkgs.nixlore.dev>
References: <299220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299220#issuecomment-2021524344
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> unless there is some Nixpkgs convention that callPackage must always return a derivation (?!?). 

no way :) neovim returns a wrapper, neovimUtils a collection of functions etc. As I thought it generates 0 rebuilds. Might break evals for people who called makeFontsConf with an alternate fontconfig. I could put it back as a function attribute, even as just a warning but usually librarires are in the callPackage pattern so I think this PR is more in line with the rest. I wonder if it's worth an entry in release notes as well ? I will let this open a few days for anyone to comment.
