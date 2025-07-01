From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.attrsToListRecursive: init
Date: Tue, 01 Jul 2025 09:56:36 +0000
Message-ID: <416113.c3023102692@nixpkgs.nixlore.dev>
In-Reply-To: <416113@nixpkgs.nixlore.dev>
References: <416113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416113#issuecomment-3023102692
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This approach was used in the module system for processing the `options` and it causes unnecessary strictness (worse performance, more errors).
So accepting this runs a risk of making the wrong thing easier.

If we do accept it, which I don't think I would recommend, the function(s) could probably be generalized a bit, and be made to look more like the `*With` functions we already have, where we take a function to determine the boundary of the recursive structure. The argument `(x: x == { })` would then make it behave like `attrsToListRecursive'` as currently specified in this PR.
