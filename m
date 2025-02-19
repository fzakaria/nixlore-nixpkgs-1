From: "Dillonb" <Dillonb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bicep: 0.32.4 -> 0.33.93, add Bicep.LangServer
Date: Wed, 19 Feb 2025 08:00:12 +0000
Message-ID: <382993.c2667838456@nixpkgs.nixlore.dev>
In-Reply-To: <382993@nixpkgs.nixlore.dev>
References: <382993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382993#issuecomment-2667838456
X-GitHub-Login: Dillonb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@khaneliman @ulrikstrid Looks like upstream is broken, related to https://github.com/grpc/grpc/issues/38538.

 I was able to get the package building on arm64-linux (I don't have access to an x86_64-darwin machine) by patching the source to downgrade from 2.69.0 to 2.68.1.

What do you think the better solution is? I could submit a PR with this patch (and request to not merge it until someone with an x64 Mac tests it 😄) or I could downgrade it back to the previous version (but keep the change to build the LSP, which is the main reason I submitted this change.)
