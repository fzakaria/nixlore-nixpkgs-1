From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: veusz
Date: Mon, 19 Feb 2024 16:11:44 +0000
Message-ID: <288235.c1952788600@nixpkgs.nixlore.dev>
In-Reply-To: <288235@nixpkgs.nixlore.dev>
References: <288235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288235#issuecomment-1952788600
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to only fail on 23.11 (and was never successfully built after 23.11 branch was created at all):
https://hydra.nixos.org/job/nixos/release-23.11/nixpkgs.veusz.x86_64-linux/all
It was failing on unstable with same error between `2023-10-23` and `2023-12-12`:
https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.veusz.x86_64-linux
```
TypeError: arguments did not match any overloaded call:
  LineSegments(x1: ValVector, y1: ValVector, z1: ValVector, x2: ValVector, y2: ValVector, z2: ValVector, prop: Optional[LineProp]): argument 2 has unexpected type 'ValVector'
  LineSegments(pts1: ValVector, pts2: ValVector, prop: Optional[LineProp]): argument 2 has unexpected type 'ValVector'
  LineSegments(a0: LineSegments): argument 1 has unexpected type 'ValVector'
```
But builds fine on unstable after build on `2024-01-13`.
