From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] signal-desktop-source: init at 7.46.0
Date: Mon, 10 Mar 2025 17:59:21 +0000
Message-ID: <388586.r2671801142@nixpkgs.nixlore.dev>
In-Reply-To: <388586@nixpkgs.nixlore.dev>
References: <388586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388586#pullrequestreview-2671801142
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for tackling this!

I think that if this approach works we could remove the binary package, or at least move it to `-bin` rather than making this one `-source`.

We do need to handle the Apple emojis to be able to legally redistribute this. However I think it should be simpler to deal with them: you should be able to just replace the `emoji-datasource-apple` dependency with `emoji-datasource-google` using a conventional patch, as long as it happens before the `pnpm.fetchDeps`.

cc Signal maintainers @Mic92 @urandom2 @bkchr @teutat3s @equirosa

cc @uninsane who I know has worked on source packaging of Signal in the past
