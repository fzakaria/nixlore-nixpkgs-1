From: "aMOPel" <aMOPel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildDenoPackage: init
Date: Mon, 11 Aug 2025 17:37:00 +0000
Message-ID: <419255.c3176049784@nixpkgs.nixlore.dev>
In-Reply-To: <419255@nixpkgs.nixlore.dev>
References: <419255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419255#issuecomment-3176049784
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aorith

I added the feature now.

with this:
```nix
  silver-bullet = buildDenoPackage {
    pname = "silver-bullet";
    version = "";
    denoDepsHash = "sha256-o/maeRY67ddiuErolu3Qq13ZX1s+HQdv2LrQANz0VEY=";
    src = fetchFromGitHub {
      owner = "silverbulletmd";
      repo = "silverbullet";
      rev = "d77f0286d8eb43c241aba8597d29d7e09d51d7b3";
      hash = "sha256-h0OEp6oDSqo2pFGlth7piR521o+K/Jl5Ap65qpHBYfI=";
    };
    binaryEntrypointPath = "silverbullet.ts";
    targetSystem = "x86_64-linux";
  };
```
the build continues past the type check, which you got the error from. the silver bullet build also needs to do some other pre build steps. those are out of scope for me, though.

Mind that you could also have achieved that by just adding `denoCompileFlags = ["--no-check"]`.

Please tell me if the `denoDepsHash` should be different for you, since that would be a bug.

@yacinehmito I guess this is interesting for you too, since this now implemented fetching the `@ts-types` files that would not appear in lockfiles (same for `<reference types=...` and `deno.json compilerOptions.types`. I am going to make an issue for that at the deno repo.

EDIT: [issue](https://github.com/denoland/deno/issues/30375)
