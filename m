From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init Modular Portable Service Layer, proof of concept
Date: Mon, 20 Nov 2023 09:38:53 +0000
Message-ID: <267111.c1818636798@nixpkgs.nixlore.dev>
In-Reply-To: <267111@nixpkgs.nixlore.dev>
References: <267111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267111#issuecomment-1818636798
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Renamed the pr: Abstract -> Portable.
It matches the RFC and is more accurate. These services are *not* abstract.
Layer feels a bit redundant to me. We don't need to think of parts of the NixOS option tree as layers, but it's not entirely wrong, in the sense that an evaluation order is implicit in the dependencies created by various option definitions (ie the expressions that are merged into the option value, and cause ordering by referencing `config`).
`services.abstract` also needs a rename. Not sure which
 - `service` (top level, singular): nice and simple, but perhaps easy to forget or mistype the `s`
 - `services.portable`: wrong in the sense that once the definitions have ended up there, they're not portable anymore; also part of the reason why `abstract` was wrong
 - `serviceGroups`: leaning into the fact that in this proof of concept, a Portable Service can define multiple daemons, units, etc.
