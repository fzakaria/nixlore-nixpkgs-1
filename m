From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: copilot-language-server-fhs: Can't build on darwin
Date: Mon, 19 May 2025 11:35:54 +0000
Message-ID: <408666.c2890680914@nixpkgs.nixlore.dev>
In-Reply-To: <408666@nixpkgs.nixlore.dev>
References: <408666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408666#issuecomment-2890680914
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am unfamiliar with Darwin, and there are some naming changes for Apple systems which are not handled gracefully. Let's see if we can fix it somehow with this package :)

I just pushed a change in my flake repo with the only major change being to switch from `stdenvNoCC` to `stdenv`. It seems like your system configuration is not supported by the `NoCC` version, but maybe going to `stdenv` will solve the issue.

Btw, this doesn't seem to be a problem with the package itself, but with changes being done in nixpkgs itself, or at least that is my best guess so far.

You can try out to build it with `nix build github:arunoruto/flake#copilot-language-server-fhs -L` and post the result here. On linux it still builds without issues so far, so it could be contained to darwin systems or even newer darwin systems.
