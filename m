From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsnes: fix build against zlib-1.3
Date: Wed, 01 Nov 2023 22:53:20 +0000
Message-ID: <263444.c1789798050@nixpkgs.nixlore.dev>
In-Reply-To: <263444@nixpkgs.nixlore.dev>
References: <263444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263444#issuecomment-1789798050
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix LGTM, upstream has been unresponsive since 2013 so there is no upstreaming it. 
I can't get this to run however, nor the version on unstable pre `zlib-1.3`

    $ nix run github:nixos/nixpkgs/0bffda19b8af722f8069d09d8b6a24594c80b352#zsnes
    ...
    *** buffer overflow detected ***: terminated
    Aborted (core dumped)

It seems to happen when initializing audio, judging by the output from `zsnes` on `23.05`.
Is this an actual breakage, or does this happen because i'm running on a stable system?
