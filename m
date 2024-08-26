From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: workaround upsteam issue 14778
Date: Mon, 26 Aug 2024 19:50:52 +0000
Message-ID: <292446.c2310961832@nixpkgs.nixlore.dev>
In-Reply-To: <292446@nixpkgs.nixlore.dev>
References: <292446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292446#issuecomment-2310961832
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still can't understand why the symbols clash. libCling does not (should not) re-export symbols. How did you conclude that the symbols are re-exported?

I judge by the nm's output. The symbols are present and visible (capital letters).

> Is the system dynamic linker (dyld) ignoring RTLD_LOCAL?

I see your point now. Maybe that's the answer
https://stackoverflow.com/questions/70660488/why-are-rtld-deepbind-and-rtld-local-not-preventing-collision-of-static-class-me

> Ah, wait. Can you also do ldd on the rest of the root libraries. Just to make sure that somehow libLLVM.so was not somehow added as needed to any of them...

https://gist.github.com/veprbl/fde9a577f2d2f2108bb36cfded9b8077
No such occurrences:
```
# for l in root_out/lib/lib*.so; do ldd $l | awk '{print "'$l'"$0}' | grep -i llvm; done
```
(gives nothing)
