From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] emacs: teach elisp builders the finalAttrs pattern
Date: Sun, 28 Jul 2024 15:09:39 +0000
Message-ID: <330589.c2254550993@nixpkgs.nixlore.dev>
In-Reply-To: <330589@nixpkgs.nixlore.dev>
References: <330589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330589#issuecomment-2254550993
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > In `generic.nix`, `pname` and `version` is implicitly passed to `stdenv.mkDerivation` with the help of `lib.adaptMkDerivation`. Note `// removeAttrs args handledArgs`. Please have a look at `lib.adaptMkDerivation`.
> CC @ShamrockLee, who authored those functions. WDYT?

`lib.adaptMkDerivation` is designed *not* to pass arguments implicitly to the base build helper, in contrast to `lib.extendMkDerivations`. Instead, arguments are passed *explicitly* by `// removeAttrs args handledArgs`.

(People are already doing this a lot in existing build helper definitions, so we still need `lib.adaptMkDerivation` in addition to `lib.extendBuildHelper`.)
