From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xz-after-bootstrap: init at & 5.6.4 add to release blockers
Date: Fri, 21 Mar 2025 09:22:39 +0000
Message-ID: <391569.c2742788097@nixpkgs.nixlore.dev>
In-Reply-To: <391569@nixpkgs.nixlore.dev>
References: <391569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391569#issuecomment-2742788097
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Why would differing outputs should be expected?
> 
> These are different sources that may have different files that can affect the build. Nix is (largely) built on the assumption that with the same inputs, you _should_ get the same outputs; this is directly against that and should thus be expected
> 
> > Can you provide examples?
> 
> From a quick test with curl:
> 
> ```nix
> curl.overrideAttrs (finalAttrs: {
>   src = fetchFromGitHub {
>     owner = "curl";
>     repo = "curl";
>     tag = "curl-${lib.replaceStrings ["."] ["_"] finalAttrs.version}";
>     hash = "sha256-Q6vGENvtpxuhehhyMSz/Q6NmJkhJgp3Vccf5H23+rrs=";
>   };
> })
> ```
> 
> The build fails outright due to the missing files in the maintainer tarball
> 
> ```
> error: builder for '/nix/store/5ahxb3cszca6kv1k8jmi37pkza62jnds-curl-8.12.1.drv' failed with exit code 1;
>        last 5 log lines:
>        > Running phase: unpackPhase
>        > unpacking source archive /nix/store/gyv2xv3cd0pnh6fn1asnfxanxw3n0x3i-source
>        > source root is source
>        > Running phase: patchPhase
>        > substitute(): ERROR: file './config.guess' does not exist
>        For full logs, run 'nix log /nix/store/5ahxb3cszca6kv1k8jmi37pkza62jnds-curl-8.12.1.drv'.
> ```

This doesn't really prove your point though, because the build is failing and not producing a different output. For the `xz` example, I also had to produce a different nix expression because the build from source needs more steps than the build from the tarball. 

> A project I personally work on -- [Prism Launcher](https://prismlauncher.org) -- distributes both the generated source tarball, as well as a custom tarball including our submodules (since GitHub will not include them by default). You can see them [here](https://github.com/PrismLauncher/PrismLauncher/releases/tag/9.2)
> 
> This setup can make it pretty easy to accidentally include the dependencies we vendor over the systems, which is basically required for many distributions that don't happen to package the sometimes obscure libraries we use.  

IMO in your tarball embeds code that is not in the original repository, maybe it is not a software supply chain attack but it's still a red flag and should be vetted appropriately. There is no easy way to differentiate between code that is added for legitimate reason and code that is added for malicious reasons (appart maybe if they generate the exact same artifacts). In that sense I stand by my proposition.


> Of course, and I'll admit I was getting pretty out of scope there with the first instance. The second -- referring to payloads split across the actual Git repo and the maintainer tarball -- is still a bit worrying to me though, as the release tarballs exist as a sort of root of trust with this implementation. How reliable is checking the artifacts of two different sources for the actions of a bad actor in one, when that same bad actor controls _both_ sources?

The idea is to remove the option of including malicious code in the release tarball *and* not in the original source. This of course doesn't prevent a malicious maintainer from putting malicious code in the VCS, but probably it makes the attack a bit less stealth and we made one more attack vector impossible to use.
