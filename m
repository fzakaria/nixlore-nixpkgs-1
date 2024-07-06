From: "t-gebauer" <t-gebauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bumblebee: should not depend on broken nvidia_11_legacy390
Date: Sat, 06 Jul 2024 09:29:43 +0000
Message-ID: <319838.c2211719252@nixpkgs.nixlore.dev>
In-Reply-To: <319838@nixpkgs.nixlore.dev>
References: <319838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319838#issuecomment-2211719252
X-GitHub-Login: t-gebauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are several weird things in your config:

1. I mentioned two separate ways to work around the "broken" `nvidia_x11_legacy390` package:
    1. Use Kernel 6.1 instead of 6.6: `linuxPackages = prev.linuxPackages_6_1;`
      This only has one obvious downside: you are now on Kernel 6.1 instead of 6.6.
    2. OR, remove the dependency on `nvidia_x11_legacy390` by setting some arguments to null.
      This has the downside that it theoretically removes bumblebee's ability to launch 32bit programs. 

    Only one of these is necessary to work around the "broken" package. If you are already using kernel 6.1 than trying not to depend on `nvidia_x11_legacy390` is pointless.

2. You are using `overrideAttrs`. But `nvidia_x11_i686`, `libglvnd_i686`, etc. are function arguments and not attributes on the derivation. You should use `override` instead.
  Currently, you adding new attributes to the derivation which wont have any effect.
  https://ryantm.github.io/nixpkgs/using/overrides/

3. You are explicitly depending on `nvidia_x11_legacy390` as the default `nvidia_x11` package. Do you need to do that? Maybe because your GPU does not support a newer driver?
In this case, even if you were using `override` correctly, to set `nvidia_x11_i686` to `null`, it still won't have any effect. 

---

My suggestion:
1. Try to trim down your config as much as possible. Only use one workaround for the "broken" `nvidia_x11_legacy390`. If you really need the `nvidia_x11_legacy390` driver for your card, than you have no choice but to use kernel 6.1.
2. Make sure you use `override` and `overrideAttrs` correctly.
    Especially be careful with `overrideAttrs`. While `override` fails if you try to replace an unknown argument, `overrideAttrs` does not.
