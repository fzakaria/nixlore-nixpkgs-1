From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang 18 does not have flag `-fno-objc-msgsend-selector-stubs`
Date: Sat, 12 Oct 2024 01:26:19 +0000
Message-ID: <343418.c2408287913@nixpkgs.nixlore.dev>
In-Reply-To: <343418@nixpkgs.nixlore.dev>
References: <343418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343418#issuecomment-2408287913
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That issue was implementing compatibility in LLD with the optimization that Apple started doing in Xcode 14. I don’t know whether LLVM’s clang performs a similar optimization or not. It doesn’t seem to have a flag controlling it.

nixpkgs builds ld64 951.9, which is the version that is shipped with Xcode 15.3. It should be compatible with the optimization that necessitated that flag if you’re trying to link code that uses it.
