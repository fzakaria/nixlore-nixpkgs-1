From: "solardiz" <solardiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: john: Missing AVX2 support
Date: Thu, 18 Jul 2024 17:11:12 +0000
Message-ID: <328226.c2237103625@nixpkgs.nixlore.dev>
In-Reply-To: <328226@nixpkgs.nixlore.dev>
References: <328226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328226#issuecomment-2237103625
X-GitHub-Login: solardiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Arch builds the project multiple times with different levels of CPU features

Yes, but upon a closer look at the commit you referenced, apparently they only build up to AVX/XOP at best, not including AVX2 and AVX512BW. Something they could want to fix. cc: @anthraxx

> so that user can choose between performance and compatibility

No, so that our automatic CPU fallback feature works (progressively invoking a less capable binary until the CPU requirement check passes, which is transparent to the user).
