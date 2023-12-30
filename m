From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlang: follow up 276984
Date: Sat, 30 Dec 2023 00:51:05 +0000
Message-ID: <277636.rc1438450529@nixpkgs.nixlore.dev>
In-Reply-To: <277636.patch.93986984b344@nixpkgs.nixlore.dev>
References: <277636@nixpkgs.nixlore.dev> <277636.patch.93986984b344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277636#discussion_r1438450529
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/beam-packages.nix b/pkgs/top-level/beam-packages.nix
> @@ -12,24 +13,28 @@
> [...]
> -    "erlangR${version}" = self.interpreters."erlang_${version}";
> -    "erlangR${version}_odbc" = self.interpreters."erlang_${version}_odbc";
> -    "erlangR${version}_javac" = self.interpreters."erlang_${version}_javac";
> -    "erlangR${version}_odbc_javac" = self.interpreters."erlang_${version}_odbc_javac";
> +    "erlangR${version}" = self.interpreters."erlang_${version}" or pkgs."erlang_${version}";
> +    "erlangR${version}_odbc" = self.interpreters."erlang_${version}_odbc" or (throw "${pkgs."erlang_${version}"} is available ?");
> +    "erlangR${version}_javac" = self.interpreters."erlang_${version}_javac" or (throw "${pkgs."erlang_${version}"} is available ?");
> +    "erlangR${version}_odbc_javac" = self.interpreters."erlang_${version}_odbc_javac" or (throw "${pkgs."erlang_${version}"} is available ?");

I hesitate between this way of writing (alias stay in aliases.nix) or use [inline aliases](https://github.com/NixOS/nixpkgs/blob/21d3b6284c75a138ecf35b948eaa58ca8ab879e3/pkgs/desktops/pantheon/default.nix#L249)
