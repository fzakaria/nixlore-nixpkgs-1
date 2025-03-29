From: "ToborWinner" <ToborWinner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.modules: simplified logic in usage of zipAttrsWith and minor cleanup
Date: Sat, 29 Mar 2025 19:32:57 +0000
Message-ID: <388748.c2764210531@nixpkgs.nixlore.dev>
In-Reply-To: <388748@nixpkgs.nixlore.dev>
References: <388748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388748#issuecomment-2764210531
X-GitHub-Login: ToborWinner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is (unfortunately) not true, because `?`-defaults only apply to the individual binding

Oh I see, I missed that, thank you. I mean of course it still works, but if you think it makes the code more fragile I can remove that change.

Personally I think it makes it less fragile. If `class` is not passed to `evalModules`, then, when extending, we are calling `evalModules` without class again, implying `class` is gonna have the same exact default as it previously did.

In my eyes, passing `class` manually (what is done without my change) might actually make it easier (rather than harder) for `evalModules` (in `extendModules`) to provide a different, unexpected result than the one of the original `evalModules` call. If we imitate the first `evalModules` call, we are more likely to get the same result than by altering the call. For example, if someone in a future commit by mistake uses `evalModulesArgs.class`, then the result of `extendModules` may be different from the original result of `evalModules`.

Either way, if you believe it's better not to change how `class` is passed, I'll remove that change. Just let me know.
