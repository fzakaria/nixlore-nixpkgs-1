From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] rocmPackages: extend ISA compatibility
Date: Sat, 30 Mar 2024 23:52:04 +0000
Message-ID: <298388.rc1545513106@nixpkgs.nixlore.dev>
In-Reply-To: <298388.patch.e30bae6a69fc@nixpkgs.nixlore.dev>
References: <298388@nixpkgs.nixlore.dev> <298388.patch.e30bae6a69fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298388#discussion_r1545513106
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/clr/default.nix b/pkgs/development/rocm-modules/6/clr/default.nix
> @@ -100,6 +100,16 @@ in stdenv.mkDerivation (finalAttrs: {
>        url = "https://github.com/ROCm/clr/commit/77c581a3ebd47b5e2908973b70adea66891159ee.patch";
>        hash = "sha256-auBedbd7rghlKav7A9V6l64J7VmtE9GizIdi5gWj+fs=";
>      })
> +    (fetchpatch {
> +      name = "Improve-hipamd-compat-check.patch";
> +      url = "https://github.com/GZGavinZhao/clr/commit/f52172a0767f88bf386dc615a3354156d023bdb8.patch";

I don't see this as an issue for this PR at all, but I'm curious.
In this patch, why write

```
  if (isGfx900CompatibleProcessor(agent_processor))
    return isGfx900CompatibleProcessor(co_processor) ? CS_PROCESSOR_COMPATIBLE : CS_INCOMPATIBLE;
```

and not 

```

  if (isGfx900CompatibleProcessor(agent_processor) && isGfx900CompatibleProcessor(co_processor))
    return CS_PROCESSOR_COMPATIBLE;
```
?
