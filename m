From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] choose-gui: init 1.3.1
Date: Thu, 04 Jul 2024 21:19:23 +0000
Message-ID: <288931.rc1666068348@nixpkgs.nixlore.dev>
In-Reply-To: <288931.rc1661560926@nixpkgs.nixlore.dev>
References: <288931@nixpkgs.nixlore.dev> <288931.rc1661560926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288931#discussion_r1666068348
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/choose-gui/package.nix b/pkgs/by-name/ch/choose-gui/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    rev = version;
> +    hash = "sha256-oR0GgMinKcBHaZWdE7O+mdbiLKKjkweECKbi80bjW+c=";
> +  };
> +
> +  buildInputs = [
> +    coreutils
> +    darwin.apple_sdk.frameworks.Cocoa
> +    xcbuild

> (I haven't been able to find super clear definitions differentiating between `buildInputs` and `nativeBuildInputs` -- would love any pointers to documentation that clearly describe them if possible so I can better understand)

Goal of `buildInputs` and `nativeBuildInputs` distinction is cross-compilation.

Dependencies used for building are needed in the `host architecture`.
Dependencies needed in the `output package` (runtime) are needed in the `target architecture`.

- `buildInputs` are for runtime dependencies, it's going to be included in the final package, because the runtime requires it.
- `nativeBuildInputs` are build time dependencies, dependencies that aren't needed in the final package but are used for the build.

So the question you should be asking is:
* Is this dependency needed for the application to run (Is it a runtime dependency)?
  - Yes => `buildInputs`.
  - No => `nativeBuildInputs`: Usually build tools, like `cmake`

`strictDeps` enables build separation. It should be `true` for all derivations but since it requires fixes, it is off by default, and we have to manually enable it. It increases the odds of a successful cross compilation.

`propagatedBuildInputs` propagates dependencies to downstream packages/derivations.

(There are other distinctions, for when bootstrapping a system, but hey. Don't get me there. I told you the basic-basic that is a start.)

So: `xcbuild` is needed during `build time`, not `runtime`. That's why it was needed there. `strictDeps` forces this separation. That's why it was failing before. We should always enable it and fix the errors. But unfortunately, we often forget about it.
