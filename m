From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using `finalAttrs.src.tag` breaks if `src` is overriden to use `rev`
Date: Tue, 25 Feb 2025 17:28:56 +0000
Message-ID: <367739.c2682748324@nixpkgs.nixlore.dev>
In-Reply-To: <367739@nixpkgs.nixlore.dev>
References: <367739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367739#issuecomment-2682748324
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But `src.tag` isn’t necessarily in the same format as `version` (e.g. `version = "1.2.3";` vs. `tag = "v1.2.3";` or `tag = "RELEASE_1_2_3";` or whatever). For anything to do with the Git repository – changelog links are one example, but not the only one, some build systems want to know the tag they’re built from, etc. – you need the `src.tag`.
