From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mise shell autocompletion fails
Date: Mon, 23 Sep 2024 07:47:51 +0000
Message-ID: <343832.c2367458628@nixpkgs.nixlore.dev>
In-Reply-To: <343832@nixpkgs.nixlore.dev>
References: <343832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343832#issuecomment-2367458628
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems like mise's completion now requires a `usage` binary to be available in PATH, which is another project from the same author.
Three solutions here:
- leave it as it is. If completion requires `usage`, then let users install it (it can be installed via `mise` as well AFAIK)
- or disable the completion for mise by default, users could generate/enable as needed
- or package `usage` binary for nixpkgs, then add it here as a runtime dependency
Need to think and investigate more.
Any opinions?
