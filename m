From: "sofiedotcafe" <sofiedotcafe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: proton-ge
Date: Tue, 25 Nov 2025 15:41:18 +0000
Message-ID: <389657.c3576299098@nixpkgs.nixlore.dev>
In-Reply-To: <389657@nixpkgs.nixlore.dev>
References: <389657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389657#issuecomment-3576299098
X-GitHub-Login: sofiedotcafe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > You can build to target that Steam FHS Target? By using that docker image they have published
> 
> Yeah, but we're talking about Hydra (and everyone's PC if you add some override with e.g. patches) downloading and caching a Debian-modified image, spawning its build in a container, achieving an artifact that isn't Nix-related at all, to then repackage its binaries in a Nix derivation. And soon include this process with the FEX-powered Proton for aarch64-linux.
> 
> That's:
> 1. Difficult to maintain from a derivation perspective;
> 2. Waste more resources building than a pure-Nix derivation;
> 3. Will run against a runtime that Steam/UMU will download pre-compiled from their archives anyway. (For UMU we could start building the runtime ourselves too, but that's even more work for (1) and (2) and more patching to do in UMU itself)
> 
> EDIT: I don't think there is any policy against this, specially due to the UMU path, if someone feels blessed to write said derivation, open a PR! The worst that could happen is some team deciding against building it in Hydra. Nothing that a one-line change in meta wouldn't be enough to comply.

Yeah, I agree with the points.
I would be fine with a proton runner or wine I could add the wine tkg, proton and proton-ge patches to, but in a way that I can add more patches if needed.
