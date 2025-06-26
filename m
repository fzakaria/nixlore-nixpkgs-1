From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: copilot-language-server-fhs: Can't build on darwin
Date: Thu, 26 Jun 2025 13:13:56 +0000
Message-ID: <408666.c3008456183@nixpkgs.nixlore.dev>
In-Reply-To: <408666@nixpkgs.nixlore.dev>
References: <408666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408666#issuecomment-3008456183
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DamienCassou I think I have a solution now for the general problem...
It isn't elegant or nice, but it will work...
In the end, we can just fetch the js version from the release options and just run `node main.js`. I have packed that up into a script, which should now run everywhere, where nodejs can be run!
Feel free to try out `nix build --accept-flake-config github:arunoruto/flake#copilot-language-server-js -L` and `nix run --accept-flake-config github:arunoruto/flake#copilot-language-server-js -- --version`
