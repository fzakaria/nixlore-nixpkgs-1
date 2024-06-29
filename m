From: "lboklin" <lboklin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Sat, 29 Jun 2024 16:24:18 +0000
Message-ID: <268378.rc1659890293@nixpkgs.nixlore.dev>
In-Reply-To: <268378.rc1617940236@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev> <268378.rc1617940236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#discussion_r1659890293
X-GitHub-Login: lboklin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comfyui/fetch-model.nix b/pkgs/by-name/co/comfyui/fetch-model.nix

I admit I've been sort of tunnel-visioning and doing my own thing. I only recently added some custom nodes from this PR, but otherwise my implementation is diverging a fair bit.

I [deviated](https://github.com/nixified-ai/flake/blob/86382c49aeff3fb910104993a45a295a8663c0e2/projects/comfyui/models/default.nix) from the original interface along the way as well.

I flattened the hierarchy, turned the attribute-based install path heuristic into an `installPath` attribute of the model, and instead of using namespacing I added model type (and base model) as extra attributes to enable filtering (if a bit more involved than tab-completing in the repl).

One problem is that fetchurl (IIRC both the one in `builtins` and `<nix/fetchurl.nix>`) would fail to automatically derive a proper name based on some civitai urls (they use url basename, which (are not only useless for civitai urls but) includes illegal characters like `?`), so `name` had to be explicitly passed in. Does `fetchurl` here not have that problem?
