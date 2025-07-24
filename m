From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] generic-builder: optimize - reduce execve calls when sourcing
Date: Thu, 24 Jul 2025 15:39:06 +0000
Message-ID: <417132.c3113954129@nixpkgs.nixlore.dev>
In-Reply-To: <417132@nixpkgs.nixlore.dev>
References: <417132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417132#issuecomment-3113954129
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's correct. I don't have enough information from your problem report to understand why it's failing... 

1. What's different about `dockerTools.streamLayeredImage` setting `enableFakechroot = true` that causes this to error?
2. Is `$NIX_BUILD_TOP` set to a directory that exists?
3. Is `$NIX_BUILD_TOP` set to a directory that's writable?
4. Is `export` remapped to something else?

I don't think I'd merge a change to `setup.sh` for this usecase specifically, especially if there were workarounds available in that specific derivation.
