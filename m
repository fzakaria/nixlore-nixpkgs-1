From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] separateDebugInfo: use CARGO_BUILD_RUSTFLAGS
Date: Tue, 17 Oct 2023 21:59:46 +0000
Message-ID: <261727.c1767256708@nixpkgs.nixlore.dev>
In-Reply-To: <261727@nixpkgs.nixlore.dev>
References: <261727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261727#issuecomment-1767256708
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tbh I was really surprised that `separateDebugInfo` mangled my rustflags. I feel like adding debug flags should be a separate option and it should be up to me to set up any debug flags I want. What if I want separate debug info, but only for line tables?

Ideally if I wanted nix to set up debug flags for me I would write something like:
```
enableDebugInfo = true;
separateDebugInfo = true;
```

Though this is a breaking change so maybe we could explicitly disable debug flags instead:
```
enableDebugInfo = false;
separateDebugInfo = true;
```

Either way though we shouldn't override `RUSTFLAGS`.
