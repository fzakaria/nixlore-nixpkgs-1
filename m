From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QTPass segfaults
Date: Mon, 26 Aug 2024 11:20:55 +0000
Message-ID: <336760.c2309967477@nixpkgs.nixlore.dev>
In-Reply-To: <336760@nixpkgs.nixlore.dev>
References: <336760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336760#issuecomment-2309967477
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do `nix shell nixpkgs#gdb -c coredumpctl debug` and then type `bt` to see the backtrace of the thread that segfaulted.

Also please answer whether you have set any magic env vars. E.g. ones that force wayland operation onto apps that don't use it by default, LD_PRELOADs, that sort of thing.  
Easiest would probably be to show the value of `config.environment.sessionVariables` aswell as any other place you set env vars at.
