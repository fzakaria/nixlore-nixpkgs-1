From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/top-level: make package sets composable (reapply)
Date: Tue, 04 Feb 2025 07:49:17 +0000
Message-ID: <376988.c2633131644@nixpkgs.nixlore.dev>
In-Reply-To: <376988@nixpkgs.nixlore.dev>
References: <376988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376988#issuecomment-2633131644
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TLDR: I am truly sorry for "breaking" anything, but I don't believe we should revert.

> To my understanding, `elaborate` should be idempotent and lossless, so we should be fixing it, not `nixos//nixpkgs.nix` or `pkgs/toplevel`.

Even, if we fix `elaborate` entirely, `buildPlatform` and `hostPlatform` should *still* not take a fully elaborated platform as arguments.

The problem with `elaborate` is this: Consider elaborating the following input:

```nix
{
  config = "aarch64-unknown-linux-musl";
  libc = "glibc";
  isMusl = false;
  isGnu = false;
  isUClibc = true;
}
```

Now... what's the result of that? Currently it's an entirely broken platform definition, depending on which piece of information you look at, with 3 different libc at the same time.

The problem here is, that this attrset mixes a variety of things together:
- `config` is clearly input and output.
- `isXXX` is clearly supposed to be a "getter" only, so output. It should not even be possible to give this as input.
- `libc` is some kind of hybrid. It's mostly defined as "getter" in `elaborate` (because it depends on `final.isXXX`), but there are a lot of overrides in `examples.nix`.

Let's assume we fix `elaborate`, so that it will either error for inconsistent input or at least ignore some of it and always return consistent output - that would still make the current interface to `nixos/nixpkgs`'s `buildPlatform` and `hostPlatform` odd. Those shouldn't take those fully elaborated systems, those should only allow to set "inputs".

> > nixos/nixpkgs: make config.nixpkgs.{[...]buildPlatform,hostPlatform} write only
> 
> These particular two are well-defined, and would be ok for other code to read from, unlike `localSystem` and `crossSystem`.

Imho, a "platform input" (for localSystem / crossSystem or for buildPlatform / hostPlatform, doesn't matter) is a different type than the "platform output" exposed as `pkgs.stdenv.xxxPlatform`. See reasoning above.

So, if those were well defined as different types, I would agree that reading from them was fine. But they are not. Right now, the mistaken assumption is, that you get the same type as `pkgs.stdenv.xxxPlatform`, so the "output type".

> I have been taking care of these entrypoints with great care, considering that literally everyone uses them, so seeing you break this more than once is rather painful to watch.

It's certainly not my intention to cause pain, so I am truly sorry about that.

I don't think I broke this twice, tbh. The revert was because I broke a test **while trying to keep those entrypoints the same**. So if you consider the current state "breaking your interfaces", then I broke them once.

But - I wouldn't even consider truly breaking them. I don't think anyone really used the interface in a way that this commit broke: By passing **elaborated systems intentionally**.

From what I can tell, the things that have been reported as broken are cases where essentially the `nixos/nixpkgs` module was almost entirely copied (nix-darwin) or the approach previously taken in `top-level/stage.nix` was mostly copied (chaotic-cx). It's unavoidable to "break" such cases, essentially with almost any change to this module. But at the same time, let's take nix-darwin's case as an example: When copying this module downstream, I assume the expectation is there to need to adjust for upstream changes here. An expectation to never having to adapt the copied module again would be unreasonable.

On the contrary: Those entrypoints / the `nixos/nixpkgs` module **were essentially previously broken**: That's because `top-level/default.nix` takes great care to keep the original `localSystem` and `crossSystem` arguments intact to **preserve the user's input**. But the `nixos/nixpkgs` module threw that concept entirely over board by elaborating the system before passing it to `pkgs/top-level` - the original user input is entirely lost.

> We should consider reverting this again, so that we can find a reliable solution.

It makes me really sad, that this discussion only happens now :(. I wish it could have happened earlier, since I started discussing `elaborate` in May 2024 in https://github.com/NixOS/nixpkgs/pull/303849#discussion_r1617804504. This is not meant to blame anyone, though.

I do think we need to expand on the solution in the future, i.e. make the entrypoints (buildPlatform, hostPlatform) stronger typed than right now (something you, @roberth, had in mind and as TODO as well). But I **strongly** believe that the change in 0a19371146130c0e2a402fd0c35f8283b0e81910 is the **right** first step to take:
- We fix how `nixos/nixpkgs` passes arguments to `pkgs/top-level`.
- We prevent the most obvious mistakes for input to `nixos/nixpkgs` by disallowing `parsed`, which is **always** a "getter" / output only, and should never be considered valid input.

Yes, we need to fix some things downstream, e.g. in nix-darwin. But essentially, we will be much better off, because any changes to implement stronger typing for those entrypoints in the future will cause much less breakage - we have already dealt with the vast majority. That's because all this invalid input just comes into play when carelessly throwing an elaborated system in there - but nobody would explicitly set `hostPlatform` to the example I made further up in this post.
