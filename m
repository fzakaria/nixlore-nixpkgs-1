From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lammps: Use cudaPackages.backendStdenv if needed
Date: Thu, 02 Jan 2025 14:24:47 +0000
Message-ID: <366528.rc1900929138@nixpkgs.nixlore.dev>
In-Reply-To: <366528.patch.cfd773a632d0@nixpkgs.nixlore.dev>
References: <366528@nixpkgs.nixlore.dev> <366528.patch.cfd773a632d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366528#discussion_r1900929138
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lammps/package.nix b/pkgs/by-name/la/lammps/package.nix

Another observation along the same lines: `.override { extraBuildInputs = as; extraCmakeFlags = bs; }` is "just" `.overrideAttrs (oldAttrs: { buildInputs = oldAttrs.buildInputs or [ ] ++ as; cmakeFlags = oldAttrs.cmakeFlags or [ ] ++ bs; })`

Arguably, this need is very common in nixpkgs, which I think is evidenced by experiments like DavHau's "drv-parts" and amjoseph's "infuse" (both being more "systematic" solutions in the sense described in the other comment). Few packages in Nixpkgs have this kind of ad hoc helpers (referring to `extraCmakeFlags`).

So I wonder if we should keep maintaining these arguments and the associated complexity.
