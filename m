From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell -p is broken when using nixpkgs.lib.nixosSystem
Date: Sun, 09 Jun 2024 21:26:35 +0000
Message-ID: <318300.c2156797392@nixpkgs.nixlore.dev>
In-Reply-To: <318300@nixpkgs.nixlore.dev>
References: <318300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318300#issuecomment-2156797392
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because nixpkgs.lib.nixosSystem is just using flakes on the host system. But that doesn't mean the target system it builds has flakes enabled.  (And by default it doesn't).

The PR unconditionally sets the setting whether flakes is enabled or not.  I think we should make it conditional instead
