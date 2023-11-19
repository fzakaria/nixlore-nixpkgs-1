From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix: fix build with clang 16
Date: Sun, 19 Nov 2023 21:42:42 +0000
Message-ID: <268191.c1817986659@nixpkgs.nixlore.dev>
In-Reply-To: <268191@nixpkgs.nixlore.dev>
References: <268191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268191#issuecomment-1817986659
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure why but this broke the build at least on darwin x86 with home-manager

Can you check the log further up to see what the error was and post that? That warning shouldn’t be causing the failure.

FWIW, I tried building both from master and nixpkgs-unstable, and helix builds for me.

```
$ nix build 'github:NixOS/nixpkgs#legacyPackages.x86_64-darwin.helix'
$ nix-store -qR ./result
/nix/store/0ly5lpwanagc5qpmnqrw8aqxb4ivw7kf-bash-5.2-p15
/nix/store/4j38m9c97qzf7zhamm7i7gyrgbikcfhn-libiconv-50
/nix/store/pka340xbqzk4r46si0hjkadk00c69a18-libcxxabi-16.0.6
/nix/store/x4s0wi6d2z38wa0jb4yf769sl1c0c50z-libcxx-16.0.6
/nix/store/pcms9c977cgfgiynxgxk14ipyaiz6g0g-helix-23.10
$ nix build 'github:NixOS/nixpkgs/nixpkgs-unstable#legacyPackages.x86_64-darwin.helix'
$ nix-store -qR ./result
/nix/store/0ly5lpwanagc5qpmnqrw8aqxb4ivw7kf-bash-5.2-p15
/nix/store/4j38m9c97qzf7zhamm7i7gyrgbikcfhn-libiconv-50
/nix/store/pka340xbqzk4r46si0hjkadk00c69a18-libcxxabi-16.0.6
/nix/store/x4s0wi6d2z38wa0jb4yf769sl1c0c50z-libcxx-16.0.6
/nix/store/pcms9c977cgfgiynxgxk14ipyaiz6g0g-helix-23.10
```
