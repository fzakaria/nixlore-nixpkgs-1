From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_`ruffle`_2024-09-12_=E2=86=92_2024-11-15?=
Date: Fri, 15 Nov 2024 15:50:48 +0000
Message-ID: <356127.c2479283825@nixpkgs.nixlore.dev>
In-Reply-To: <356127@nixpkgs.nixlore.dev>
References: <356127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356127#issuecomment-2479283825
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Howdy. I just recently updated `master` to 2024-11-07 in #354516. This should flow to nixos-unstable soon, but [the build has been broken for a bit](https://status.nixos.org/). Looks like the channel blocker was fixed in #356159, which got merged 3 hours ago (so I reckon in a day or two it should flow through.)

It should be easy to pull Ruffle from Nixpkgs master in the meantime, if you need it. For example, with flakes:
```console
$ nix run github:NixOS/nixpkgs#ruffle
```
Or without:
```console
$ nix-shell https://github.com/NixOS/nixpkgs/archive/a8eb04832bed6c5cee8cd2d148a77644c5a4197f.tar.gz -A ruffle --run ruffle_desktop
```
(I reckon you likely already know how to do this but I'm putting all of this information here for the benefit of anyone else that is interested, too.)

I can see that there are a few material improvements in Ruffle 2024-11-15 that are not in 2014-11-07. Please let me know if these are important to you, I can update the package shortly if so.

(Also, I haven't been backporting into stable. If that's important to anyone, I can start, since Ruffle updates are not breaking.)
