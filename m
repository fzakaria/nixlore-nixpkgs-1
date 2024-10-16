From: "Azeirah" <Azeirah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Wed, 16 Oct 2024 12:12:40 +0000
Message-ID: <268378.c2416644391@nixpkgs.nixlore.dev>
In-Reply-To: <268378@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#issuecomment-2416644391
X-GitHub-Login: Azeirah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Azeirah I've finally gotten a chance to sit down and try this out on an AMD GPU I have (it didn't have NixOS, which is another story). I'm seeing the exact same error you are. My attempts so far to override `torch` with `torchWithRocm` have failed. I see @fazo96 was tracking this same problem in earlier work, and I don't think it got anywhere, though it was due to compilation times and not build failures, I think? There's a lot of history in this PR :D
> 
> #268736 implies that we can just use `torchWithRocm`, but I'm not sure how. I've tried a few different things, with this one being the most promising:
> 
> ```nix
>   nixpkgs.overlays = [
>     (final: prev: {
>       pythonPackagesExtensions = [(py-final: py-prev: {
>         transformers = py-prev.transformers.override {
>           torch = py-prev.torchWithRocm;
>         };
>         safetensors = py-prev.safetensors.override {
>           torch = py-prev.torchWithRocm;
>         };
>         accelerate = py-prev.accelerate.override {
>           torch = py-prev.torchWithRocm;
>         };
>         torchaudio = py-prev.torchaudio.override {
>           torch = py-prev.torchWithRocm;
>         };
>       })];
>   })
> ];
> ```
> 
> @SomeoneSerge you posted about how `torchWithRocm` can build in #268736 - is that feasible here? I'm I simply doing this incorrectly?

Hi! While it's not exactly what you're looking for at all here, I think it's useful enough to mention. I got comfyUI working on Nix in a manner of minutes via a few shortcuts.

If you're interested, let me know. I'll grab my shovel and go start digging for nuggets in my OS config.

It has to do with distrobox, and I know distrobox is sacrilege in the Church of Nix, but I just think it's a beautiful case of endosymbiosis.
