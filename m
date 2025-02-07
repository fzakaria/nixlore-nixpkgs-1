From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: replace substituteAll with replaceVars (the end)
Date: Fri, 07 Feb 2025 21:08:43 +0000
Message-ID: <376800.c2644131873@nixpkgs.nixlore.dev>
In-Reply-To: <376800@nixpkgs.nixlore.dev>
References: <376800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376800#issuecomment-2644131873
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think what's happening here is... we only test half of the replacements this way. What I actually need to do in `build-replace-vars`, is to build **two** derivations, one replacing everything with null, one replacing everything with a fixed string. Otherwise, I am not exercising both error paths of `replaceVars`.

Another way to look at this is, that `replaceVars` is currently broken, because it allows you to pass arbitrary arguments as `null` and doesn't throw an error when they're not in the file.
