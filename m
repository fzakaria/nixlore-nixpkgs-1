From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gitstatus on x86_64-darwin
Date: Mon, 25 Nov 2024 19:31:44 +0000
Message-ID: <358116.c2498867597@nixpkgs.nixlore.dev>
In-Reply-To: <358116@nixpkgs.nixlore.dev>
References: <358116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358116#issuecomment-2498867597
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

grep is in the stdenv. https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/common-path.nix#L6 so there is some other issue going on causing it to fail to build but report success.  if you have access to the environment which is failing can you look at the path? it probably has a `gnugrep` in there with an empty bin directory.  getting a log from that build would be helpful.
