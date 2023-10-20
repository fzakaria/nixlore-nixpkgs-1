From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/stdenv: rewrite manual build procedure to be closer to an auto-build
Date: Fri, 20 Oct 2023 01:48:35 +0000
Message-ID: <262137.rc1366347134@nixpkgs.nixlore.dev>
In-Reply-To: <262137.patch.8f9e7321f312@nixpkgs.nixlore.dev>
References: <262137@nixpkgs.nixlore.dev> <262137.patch.8f9e7321f312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262137#discussion_r1366347134
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -101,25 +101,48 @@ genericBuild
> [...]
> +echo "$buildPhase"
> +# Or, if that is empty, for instance, if it is using a function:
>  type buildPhase
>  ```
>  then change it in a text editor, and paste it back to the terminal.
> 
> +Note that this method may have some inconsistencies in environment variables compared to a normal build within the sandbox.
> +The following are known limitations which are resolved by using `nix develop` in place of `nix-shell`:

I'm very much not keen on casually advertising experimental features in authoritative documentation, for similar reasons as in the other comment: I observe that it produces cognitive dissonance for beginners about the state of maintenance and support of stable vs. experimental interfaces (and I'm dealing with the fallout regularly) and it seems to lead to people assuming it's the default thing to do, while that's clearly not intended by Nix maintainers: [users should not unwittingly rely on experimental features](https://nixos.org/manual/nix/unstable/contributing/experimental-features) but rather know what they're doing and why. We need feedback on the design, not more people's ingrained setups and habits to break when refining it.

There's a still unwritten policy in Nixpkgs supporting that (help appreciates!), and this is why there is no mention of experimental features.

I think it's good to have that bit of information *somewhere*, but this PR won't suffer if it's not right here. It may as well be in a Wiki page.
