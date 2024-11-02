From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _7zz: use `asmc` on x86 Linux
Date: Sat, 02 Nov 2024 17:23:21 +0000
Message-ID: <353157.rc1826605233@nixpkgs.nixlore.dev>
In-Reply-To: <353157.patch.4b6a0f744493@nixpkgs.nixlore.dev>
References: <353157@nixpkgs.nixlore.dev> <353157.patch.4b6a0f744493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353157#discussion_r1826605233
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asmc/package.nix b/pkgs/by-name/as/asmc/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "MASM‐compatible assembler";
> +    homepage = "https://github.com/nidud/asmc";
> +    changelog = "https://github.com/nidud/asmc/blob/${finalAttrs.src.rev}/source/asmc/history.txt";
> +    license = lib.licenses.gpl2Only;
> +    sourceProvenance = [ lib.sourceTypes.fromSource ];

I did a bit of reading and these details might not be right :cry: 

https://github.com/nidud/asmc/issues/15

> Asmc is a fork of [JWasm](https://github.com/Baron-von-Riedesel/JWasm) so it was originally written in C.

With JWasm using the Open Watcom license we're having problems with

https://github.com/Baron-von-Riedesel/JWasm/blob/036df3a2e7d5b7d9ecb1e162507d93b1f92ec285/Html/License.html#L13

https://github.com/Terraspace/UASM/blob/master/License.txt#L1-L12

I don't know the ins-and-outs of the "fork" but IDK if asmc can count as just gpl2Only :thinking:
I'm not giving specific statements here, just questioning.

---

> > It's weird to have an open source project that relies on binary blobs.
> All open source relies on binary blobs.

Looks like it was changed to not use a binary for the build but does rely on a good chunk of assembly

> I've managed to produce a somewhat functional source for the GNU assembler.

> Okey, so I will just use the modified source then.
> The Linux binaries are now removed and the makefile updated.

https://github.com/nidud/asmc/commit/2327fb98340f75c39d6809409a35feb7509a012a

It's not exactly bytecode but would this be a case to use `binaryBytecode` or from source is fine?
