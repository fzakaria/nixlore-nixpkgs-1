From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Superfluous use of `finalAttrs.{pname,version}` introducing overriding traps
Date: Mon, 08 Sep 2025 06:23:14 +0000
Message-ID: <310373.c3264779654@nixpkgs.nixlore.dev>
In-Reply-To: <310373@nixpkgs.nixlore.dev>
References: <310373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310373#issuecomment-3264779654
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's clear why `repo = finalAttrs.pname` is an anti-pattern, but I don't think it makes sense to decouple `version` from `src`.

I find it more confusing if `src` doesn't change when overriding `version`. It's definitely an issue that if you already have the original `src` cached, it will be silently accepted. Although, like @Aleksanaa pointed out in https://github.com/NixOS/nixpkgs/issues/310373#issuecomment-2130945027 & @eclairevoyant pointed out in https://github.com/NixOS/nixpkgs/issues/310373#issuecomment-2210834345, that's more of a design flaw with how the hash is computed.

The suggestion to take `src` as a input, doesn't change this. It just lets you use `.override` instead of `.overrideAttrs`. Also like @Aleksanaa pointed out, you'd lose out on the shorthand that lets you override just the `src` hash:

```nix
packageName.overrideAttrs (oldAttrs: {
  version = "0.1.1";

  src = oldAttrs.src.overrideAttrs {
    outputHash = "...";
  };
})
```

> i believe we should be thinking of version with rev in the same way as we do pname and repo as described in https://github.com/NixOS/nixpkgs/issues/277994. this obviously isn't a one to one comparison (version is much more likely to be related to the rev after all), but i think it's important to not equate or tie this two together as they won't always be related. a big example here is with unstable- packages

@getchoo There are certain cases like `unstable-` packages where you can't derive `src` from `version`, but I think that if you can derive `src` from `version`, they should be explicitly coupled together. I can't think of an exception to this. Even if there is an exception, it should be applied on a case-by-case basis, not as a general rule for all packages.

I mainly wanted to point this out because people are referencing this PR to discourage the use of `finalAttrs.version`, but I think we should actually be encouraging it over using `rec` / repeating the version.
