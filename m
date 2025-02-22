From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vale-ls: path to vale is hardcoded
Date: Sat, 22 Feb 2025 20:49:27 +0000
Message-ID: <383832.c2676389708@nixpkgs.nixlore.dev>
In-Reply-To: <383832@nixpkgs.nixlore.dev>
References: <383832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383832#issuecomment-2676389708
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not just the config file, but the styles to.

It might be possible to design a home-manager module that somehow somehow setups `~/.config/vale` to  have the required styles and config.

Except: styling is typically a per project thing, and would best setup in the flake of the project. But unfortunately the vale-ls wrapper will override any vale already in the PATH and use the default version instead.

Maybe it would be better if we omitted the wrapper completely, and the caller was responsible for doing ensuring vale is available in the PATH (whether by the local environment, flake or a wrapper or something)?
