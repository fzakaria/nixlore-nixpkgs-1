From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] replaceVars: init
Date: Tue, 06 Aug 2024 20:30:30 +0000
Message-ID: <301350.c2272095140@nixpkgs.nixlore.dev>
In-Reply-To: <301350@nixpkgs.nixlore.dev>
References: <301350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301350#issuecomment-2272095140
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Robert, I'm pretty set on the argument order (attrset last) and the semantics (`name` = value, where name in the source is `@name@`). They correspond the actual need and usecase in nixpkgs, and they're similar to other well-known functions like `callPackage`. Considering future additions other than _maybe_ directories is, in my view, out of scope. My view: YAGNI.

On the other hand, I'm very open to other names than `replaceInPath`, especially if they help with the ill-at-ease feeling you have about `name` => `@name@`.

What about `replaceVarsInPath` or `replaceVarsByAttrs`, following the name of `--subst-var` and `--subst-var-by`, both of which have the `@name@` convention? Or `replaceAllVarsInPath`?
