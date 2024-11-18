From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch-shebangs: drop use of `sed -i`
Date: Mon, 18 Nov 2024 02:52:51 +0000
Message-ID: <356585.c2481831910@nixpkgs.nixlore.dev>
In-Reply-To: <356585@nixpkgs.nixlore.dev>
References: <356585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356585#issuecomment-2481831910
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `sed -i` creates a temporary file in the same directory as the input file and replaces the input file with the temporary file. If the input file is located directly under /nix/store, `sed -i` will attempt to create a temporary file in /nix/store. This will fail on Darwin with the sandbox enabled as the default sandbox profile does not allow write access to /nix/store (see #343576). Fix this by making `sed` write to a manually-created temporary file instead of using `sed -i`.

I am not sure I understand the problem. if `sed -i` failed to write a temporary file then replacing the original will fail as well as the temporary file is written in the same directory.
