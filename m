From: "Niols" <Niols@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] OCaml: bump ppxlib, ppx_deriving and ppx_deriving_yojson
Date: Mon, 19 May 2025 07:56:52 +0000
Message-ID: <407833.c2890004264@nixpkgs.nixlore.dev>
In-Reply-To: <407833@nixpkgs.nixlore.dev>
References: <407833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407833#issuecomment-2890004264
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed it does. I started chasing that yesterday and already have version bumps for a bunch of other PPXes. This is a problem we will face constantly: `ppxlib` changes API with almost every version bump, breaking all the PPXes that depend on it.

I suppose the solution is what is already in place:

- offer many versions of `ppxlib`
- offer several versions of PPXes depending on the version of `ppxlib`
- find a default of `ppxlib` that builds everything

This last point sounds tricky. For the time being, we could keep 0.33. For instance, `ppx_deriving` and `ppx_deriving_yojson` (as well as some others) have a new version that supports `ppxlib` 0.36, but the JaneStreet PPXes don't at the moment. However, as time goes on, I expect this version alignment problem to become harder and harder, especially with PPXes whose development is abandoned.

In the meanwhile, I can add version bumps for other PPXes that support `ppxlib` 0.36 but put back 0.33 as the default version for `ppxlib`.
