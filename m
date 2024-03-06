From: "jmarmstrong1207" <jmarmstrong1207@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Vesktop
Date: Wed, 06 Mar 2024 07:57:46 +0000
Message-ID: <293083.c1980282283@nixpkgs.nixlore.dev>
In-Reply-To: <293083@nixpkgs.nixlore.dev>
References: <293083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293083#issuecomment-1980282283
X-GitHub-Login: jmarmstrong1207
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: I've done `nix --extra-experimental-features "nix-command flakes" develop github:NixOS/nixpkgs/release-23.11#vesktop`, then ran `runPhase unpackPhase`, and checked the pnpm-lock.yaml file. It's using tsx v4.6.0, which I think is the source of the problem.

Here is from the official tsx repo, showing that this problem has been fixed with v4.6.1 as well: 
https://github.com/privatenumber/tsx/issues/421

The easiest way to fix this I guess is to just push Vesktop 1.5.0 to 23.11?
