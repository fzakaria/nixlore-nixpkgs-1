From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: Removal of uneeded argument
Date: Sun, 26 May 2024 18:32:47 +0000
Message-ID: <313981.c2132326494@nixpkgs.nixlore.dev>
In-Reply-To: <313981@nixpkgs.nixlore.dev>
References: <313981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313981#issuecomment-2132326494
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A little command I made along the way, this should get you a list of all the files that have any given type of the unused lamda pattern. `nix run nixpkgs#deadnix -- pkgs -o json | nix run nixpkgs#jq -- -n '[inputs] | .[] | select(.results[].message == "Unused lambda pattern: fetchFromGitHub") | .file'`
