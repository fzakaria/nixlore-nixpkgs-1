From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build failure: zathura
Date: Sun, 17 Dec 2023 21:51:23 +0000
Message-ID: <274276.c1859294974@nixpkgs.nixlore.dev>
In-Reply-To: <274276@nixpkgs.nixlore.dev>
References: <274276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274276#issuecomment-1859294974
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is due to xvfb-run only supporting linux, so it won't be built on darwin. The strange thing is why it is being required if girara has `doCheck = !stdenv.isDarwin`? It should just skip it.
