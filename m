From: "nathanregner" <nathanregner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mvnd: fix build with graalvm-ce 24
Date: Tue, 20 May 2025 23:52:16 +0000
Message-ID: <407817.c2896081497@nixpkgs.nixlore.dev>
In-Reply-To: <407817@nixpkgs.nixlore.dev>
References: <407817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407817#issuecomment-2896081497
X-GitHub-Login: nathanregner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed it's rather fragile/janky. Another approach I was considering is bypassing the plugin entirely: https://github.com/NixOS/nixpkgs/compare/master...nathanregner:nixpkgs:mvnd-java24-approach-2?expand=1. The patch would probably break on a source update, but at least we can (theoretically) support future versions of graalvm without issue

The main reason I didn't go with `graalvmPackages.graalvm-oracle_17` is the unfree license (and therefore lack of a Hydra build). But I'm not opposed to it if that's the preferred approach
