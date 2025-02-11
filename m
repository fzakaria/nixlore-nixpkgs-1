From: "bdesham" <bdesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: Stackage LTS 22 -> 23; ghc: 9.6.6 -> 9.8.4
Date: Tue, 11 Feb 2025 01:45:20 +0000
Message-ID: <371032.c2649633753@nixpkgs.nixlore.dev>
In-Reply-To: <371032@nixpkgs.nixlore.dev>
References: <371032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371032#issuecomment-2649633753
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann I apologize; I didn’t explain the actual issue very well. The `tls < 2.0` constraint in pinboard-notes-backup is a “real” constraint: if the program is built with `tls >= 2.0`, it will *build* correctly but fail at runtime. (The purpose of the program is to talk to one particular web server, and that server does not support the newer TLS configurations that the `tls` package started requiring in version 2.0.) So the program really needs to be built with a pre-2.0 version of `tls`. That’s what I was trying to accomplish with my comment above 😅
