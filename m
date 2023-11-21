From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapNeovimUnstable: add appName option
Date: Tue, 21 Nov 2023 23:28:20 +0000
Message-ID: <268412.c1821857070@nixpkgs.nixlore.dev>
In-Reply-To: <268412@nixpkgs.nixlore.dev>
References: <268412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268412#issuecomment-1821857070
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

by "an alias" do you refer to `ln -s $out/bin/nvim $out/bin/${appName}` ? I would put it in a fixupPhase. `mv bin/nvim bin/${appName}` for instance. The `nvim` executable must disappear if you create an appname version of it else you will get "nvim" collisions (you might have some for the providers too, I had not put https://github.com/NixOS/nixpkgs/issues/190812 in case someone relied on those but we might be able to remove them).
