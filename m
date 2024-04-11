From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lib.types.coercedTo`: `coercedType` must not have submodules. Why?
Date: Thu, 11 Apr 2024 11:51:33 +0000
Message-ID: <303004.c2049526378@nixpkgs.nixlore.dev>
In-Reply-To: <303004@nixpkgs.nixlore.dev>
References: <303004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303004#issuecomment-2049526378
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only the `coercedType`'s `.check` is used to determine whether the value needs to be coerced or not. All other fields of `coercedType`, including its merging behavior and submodules, are entirely ignored. Thus, `coercedTo (submodule { ... }) ...` is the same as `coercedTo (attrsOf raw) ...`, since both `submodule` and `attrsOf` just have `.check = isAttrs`.
