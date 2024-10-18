From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim: `withNodeJs` regressed
Date: Fri, 18 Oct 2024 13:51:01 +0000
Message-ID: <349496.c2422528054@nixpkgs.nixlore.dev>
In-Reply-To: <349496@nixpkgs.nixlore.dev>
References: <349496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349496#issuecomment-2422528054
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this was not intended but a plugin should use `g:node_host_prog` anyway so it should not have been breaking. What/how do you use withNodeJs for ?

EDIT: and furthermore it should see https://github.com/neovim/node-client in its node env so it has always been broken ?

EDIT2: as a (temporary?) workaround, you can pass `["--suffix" "PATH" ":" (lib.makeBinPath [ nodejs ])]` to `wrapperArgs`
