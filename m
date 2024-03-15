From: "feathecutie" <feathecutie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] formats.kdl: init
Date: Fri, 15 Mar 2024 02:28:50 +0000
Message-ID: <295211.c1998832502@nixpkgs.nixlore.dev>
In-Reply-To: <295211@nixpkgs.nixlore.dev>
References: <295211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295211#issuecomment-1998832502
X-GitHub-Login: feathecutie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that KDL could very well be serialized entirely in Nix, and to be honest, that would be my personally preferred method too.

However, this implementation heavily follows the existing standards already set up by other formats in `pkgs.formats` like JSON or YAML, and both of these formats do not get serialized in Nix, even though they would arguable be even simpler to implement than KDL.
[JSON gets serialized via `builtins.toJSON`](https://github.com/NixOS/nixpkgs/blob/e6aefe20a154a8ba187d6c0bad26eddbcba0d259/pkgs/pkgs-lib/formats.nix#L64) while [YAML gets serialized via a dedicated `json2yaml` application](https://github.com/NixOS/nixpkgs/blob/e6aefe20a154a8ba187d6c0bad26eddbcba0d259/pkgs/pkgs-lib/formats.nix#L79) (provided by the `remarshal` package), so for this reason (and because of @AgathaSorceress's [comment](https://github.com/NixOS/nixpkgs/issues/198655#issuecomment-1453525659) and [reference implementation](https://github.com/NixOS/nixpkgs/issues/198655#issuecomment-1455212806) using a well maintained KDL library, instead of something we would have to write and maintain by hand), this is the path I decided to take too.
I did assume that import-from-derivation is generally frowned upon in nixpkgs, but if something as essential as `pkgs.formats.yaml` is also implemented this way, there has to be a good reason.

If a purely Nix based implementation is preferred, I would be up for helping to implement this (though it seems you (@sodiboo) do already have a pretty good working implementation), however this is my first nixpkgs PR so I'm unsure who is fit to "decide" this.

Regarding type annotations, I agree that they would be easy to implement, and it would definitely make sense to integrate them. I will try to do that once I have some free time in the upcoming days.

I do honestly think that being able to generate comments is just not important for a language-to-language serializer, since comments do not (or at least should not) have semantic meaning, and the semantic meaning is the main focus of the document here. In my opinion, this is out of scope.
