From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gotools: 0.30.0 -> 0.34.0
Date: Sun, 15 Jun 2025 17:27:11 +0000
Message-ID: <416508.c2974322367@nixpkgs.nixlore.dev>
In-Reply-To: <416508@nixpkgs.nixlore.dev>
References: <416508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416508#issuecomment-2974322367
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder why vimPlugins.vim-go wasn't picked up in the initial nixpkgs-review

That's because all those vim plugins have `meta.hydraPlatforms = [ ]` set. That means they don't cause a rebuild for hydra, thus CI won't label them as review. And when nixpkgs-review fetches eval results from GHA, it will also not see them.
