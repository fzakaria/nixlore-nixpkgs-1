From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: Disable failing doCheck on aarch64-darwin
Date: Sat, 25 Oct 2025 21:30:54 +0000
Message-ID: <359214.c3447780630@nixpkgs.nixlore.dev>
In-Reply-To: <359214@nixpkgs.nixlore.dev>
References: <359214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359214#issuecomment-3447780630
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually from what I could gather, this env var is created by Core Foundation initialization by the dynamic linker. So sblc probably wasn't linked against CoreFoundation before, and something in stdenv probably changed so it is. Though I haven't verified if that's actually the case, but it would explain it.
