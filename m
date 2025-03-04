From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electron-bin: don't wrap inside libexec
Date: Tue, 04 Mar 2025 18:01:40 +0000
Message-ID: <386808.c2698484068@nixpkgs.nixlore.dev>
In-Reply-To: <386808@nixpkgs.nixlore.dev>
References: <386808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386808#issuecomment-2698484068
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we look at `electron_33.unwrapped` we can see that it doesn't have any wrapping done. Same with `chromium.browser` (here, `.browser` is `.unwrapped`). The only wrapping is done via wrapping the `electron`/`chromium` binary.

This means that it's very likely that the extra wrapping that was done before this PR, was unnecessary, thus removable.
