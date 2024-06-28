From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] trivial: make pkgs.writeText always fixed output
Date: Fri, 28 Jun 2024 05:37:48 +0000
Message-ID: <318872.c2196177709@nixpkgs.nixlore.dev>
In-Reply-To: <318872@nixpkgs.nixlore.dev>
References: <318872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318872#issuecomment-2196177709
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general I don't think this is correct.  FODs are not allowed to have references, but `writeText` is often used to create a file with references.  In cases where references are not required, there's already `builtins.toFile`, which does the same thing but is a FOD.

So I think this needs to be reverted, but there's still something we could do to reduce the rebuilds as mentioned in the motivation: switch to using builtins.toFile everywhere we don't need references, and document clearly that builtins.toFile should be preferred where possible.  Currently it seems writeText is way overused in Nixpkgs.

Thanks a lot for trying this though!
