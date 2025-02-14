From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tectonic: move to by-name
Date: Fri, 14 Feb 2025 02:59:49 +0000
Message-ID: <381668.c2658155212@nixpkgs.nixlore.dev>
In-Reply-To: <381668@nixpkgs.nixlore.dev>
References: <381668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381668#issuecomment-2658155212
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > * The 2nd and the 3rd commits also have a downside: it seems that moving to aliases will make the dependency packages (`tectonic-unwrapped` and `biber-for-tectonic`) invisible to consumers; [they no longer show up in hydra evals](https://github.com/NixOS/nixpkgs/actions/runs/13302608858/attempts/1#summary-37146864727), so probably also not on search.nixos.org.
> 
> But the aliases should still have these attributes, so they will become invisible only if someone explicitly disables aliases no?

Yes, aliases are allowed by default so most people using `tectonic-unwrapped` and `biber-for-tectonic` will be able to keep using them; we do have backward compatibility! What I mean is that these attributes will stop being _advertised_ on search.nixos.org or hydra, as these services do not evaluate aliases.
