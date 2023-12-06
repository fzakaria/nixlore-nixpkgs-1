From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Rename to Nixpkgs reference manual and restate purpose
Date: Wed, 06 Dec 2023 02:56:25 +0000
Message-ID: <272183.rc1416593597@nixpkgs.nixlore.dev>
In-Reply-To: <272183.rc1416039944@nixpkgs.nixlore.dev>
References: <272183@nixpkgs.nixlore.dev> <272183.rc1416039944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272183#discussion_r1416593597
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -1,13 +1,15 @@
> [...]
> 
> -This directory houses the sources files for the Nixpkgs manual.
> +This directory houses the sources files for the Nixpkgs reference manual.
> 
> -You can find the [rendered documentation for Nixpkgs `unstable` on nixos.org](https://nixos.org/manual/nixpkgs/unstable/).
> -The rendering tool is [nixos-render-docs](../pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs), sometimes abbreviated `nrd`.
> +Going forward, it should only contain [reference](https://nix.dev/contributing/documentation/diataxis#reference) documentation.
> +For tutorials and guides, contribute to <https://nix.dev/> instead.

To repeat in other words what @roberth wrote: Reference documentation should live with or in the code, no one disputes that. How to use the code with help of reference documentation in practice however is a different story altogether. 

We tend to have many typical use cases that mix and match Nix, Nixpkgs, and NixOS, and sometimes don't (actively) involve some of them at all. Historically this resulted in bits and pieces of documentation ending up in many different places, such as NixOS hacks and workarounds in the Nix manual, or very specific details about Nix in the NixOS manual. And, except for the NixOS Wiki, there was no place to drop integrated examples. This led many people to just write things on their personal blogs.

I see this is the primary reason for the current state of affairs, where users have to open a thousand tabs to find everything they need. In my opinion there are two ways out of that:
1. Only document things in a reference manual that actually concern that component, and have a place for overarching use cases.

    This is what we're doing right now. nix.dev is supposed to be the place for integration. It has the advantage that it caters better to both ends of the user spectrum: people who use everything in the Nix ecosystem indiscriminately, and in particular live on NixOS, and people who only use Nix as a tool embedded in some other ecosystem. Both get an overview in one place and can immediately dig down into specifics they care about.
    
    I think this strategy is slowly paying off.
 
2. Put everything in one big repository and put information where it seems fit, ideally in some structured format, and aggregate automatically.

   Asymptotically this would likely be a lot less effort for everyone. But in the short term it seems to be a huge infrastructure investment, and as long as that isn't made it would probably just worsen the structurelessness. We've in fact been trying to come up with cheap partial solutions in the past year, and then resorted to just writing more documentation instead. Not even speaking of making such a large change as moving Nix into the Nixpkgs monorepo being quite a challenge in terms of coordination.
   
Which means that it's not exclusive, but can be thought of in sequence.

That said, most of what anyone may want to write is already likely to fit best into in-tree documentation. nix.dev should be a thin wrapper around that, providing overview for beginners. The hard part at the moment is to find the right spot for contributions, and will take some time until we collectively figure that out.
