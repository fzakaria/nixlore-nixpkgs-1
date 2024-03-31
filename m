From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlton: 20210107 -> 20210117
Date: Sun, 31 Mar 2024 14:33:50 +0000
Message-ID: <300406.c2028774600@nixpkgs.nixlore.dev>
In-Reply-To: <300406@nixpkgs.nixlore.dev>
References: <300406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300406#issuecomment-2028774600
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the old attrname has already been out in the wild for a while, I imagine at least some people are using it (and indeed I see at least a few with a [gh code search](https://github.com/search?q=language%3Anix+mlton20210107+-path%3Apkgs%2Fdevelopment%2Fcompilers%2Fmlton%2Fdefault.nix&type=code)).

The standard procedure for removing/renaming an old attr people could be using is to give it an entry in https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/aliases.nix to either silently remap it to the correct attr or at least give a clear explanation of why it was removed and what to do about it. (This helps minimize confusion when people rebuild expressions that depended on this against a nixpkgs where it is now no longer present.) 

That said, I'm not quite sure if this is a case where the alias should just remap to the correct attr (that's my inclination), or if it should throw and refer to the correct attrname. Hopefully a commiter will chime in, but you can also just optimistically pick the approach that makes sense and let review sort it out.
