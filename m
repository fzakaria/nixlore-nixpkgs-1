From: "kiike" <kiike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basedpyright: 1.19.0 -> 1.21.0
Date: Fri, 08 Nov 2024 09:14:50 +0000
Message-ID: <354204.c2464199379@nixpkgs.nixlore.dev>
In-Reply-To: <354204@nixpkgs.nixlore.dev>
References: <354204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354204#issuecomment-2464199379
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think they still need to be there, yes. `docstubs` needs to be in the `let [...] in` block, and that needs access to `src`, which needs access to `version`.
> 
> Ins't this achievable with `finalAttrs` or `rec` ? (I could be wrong).

I moved the docstubs block so that we can achieve the same effect inside the `rec`. After this change, the docstubs are not in a separate derivation so the result can't be reused in case of incremental building. Not a drama, though.

As for the `rec`, I can't seem to find examples of the `finalAttrs` pattern with `buildNpmPackage` so it might be not compatible. For now it looks like `rec` might be the only way.
