From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsclient-commands: init at unstable-2023-09-22
Date: Tue, 16 Jan 2024 22:50:49 +0000
Message-ID: <276376.c1894647173@nixpkgs.nixlore.dev>
In-Reply-To: <276376@nixpkgs.nixlore.dev>
References: <276376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276376#issuecomment-1894647173
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Janik-Haag problem isolated and fixed: we need to use buildPhase instead of installPhase, as the default buildPhase will try to use the normal go project layout of one package per directory, which emacsclient-commands does not follow.
