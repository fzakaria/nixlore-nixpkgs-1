From: "viperML" <viperML@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geteduroam-cli: init at 0.4
Date: Tue, 21 Jan 2025 11:00:38 +0000
Message-ID: <374524.c2604402823@nixpkgs.nixlore.dev>
In-Reply-To: <374524@nixpkgs.nixlore.dev>
References: <374524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374524#issuecomment-2604402823
X-GitHub-Login: viperML
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GUI part uses pkg-config at runtime to discover the libraries to `dlopen`, do you know of any prior work on something like this?

Naively using `wrapProgram` to set `PKG_CONFIG_PATH` is not OK, because each dependency has its own dependencies which are set by the pkg-config hook. E.g. pango also adds harfbuzz in the shell hook.

I have no idea how to procceed with this @GaetanLepage
