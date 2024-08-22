From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btop: enable ROCm support
Date: Thu, 22 Aug 2024 18:59:20 +0000
Message-ID: <296468.c2305436154@nixpkgs.nixlore.dev>
In-Reply-To: <296468@nixpkgs.nixlore.dev>
References: <296468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296468#issuecomment-2305436154
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Oh I can just add this to my config?
> 
> Sure, like `environment.systemPackages = [ (btop.override { ... }) ]`. You can use it in scripts too:
> 
> ```
> let
>   btop' = btop.override { ... };
> in
> writeScriptBin "do-something" ''
>   # something
>   # ...
>   ${lib.getExe btop'}
>   # ...
>   # something else
> ''
> ```
> 
> et cetera (`btop` is here only as an example). If you wish to enable `rocmSupport` for an entire NixOS configuration, you can set `nixpkgs.config.rocmSupport = true`. All of that should be documented in https://nixos.org/manual/nixpkgs/unstable/ (in a more general form)

Thanks man, [I had this line but it didn't enable system wide rocm support](https://search.nixos.org/options?channel=24.05&show=hardware.amdgpu.opencl.enable&from=0&size=50&sort=relevance&type=packages&query=rocm). I keep asking these questions because it isn't obvious or clear.
