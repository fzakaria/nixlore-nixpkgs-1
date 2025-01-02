From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lammps: Use cudaPackages.backendStdenv if needed
Date: Thu, 02 Jan 2025 16:55:21 +0000
Message-ID: <366528.rc1901074225@nixpkgs.nixlore.dev>
In-Reply-To: <366528.patch.cfd773a632d0@nixpkgs.nixlore.dev>
References: <366528@nixpkgs.nixlore.dev> <366528.patch.cfd773a632d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366528#discussion_r1901074225
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lammps/package.nix b/pkgs/by-name/la/lammps/package.nix

I see. I'll stop posting confusing messages. My opinion on behalf of cuda-maintainers is that the "officially" advertised way to use cuda in nixpkgs is to `import nixpkgs { config.cudaSupport = true; }` (because of transitive dependencies, it's safer to just re-evaluate the whole nixpkgs). So I would ask that `lammps` treats `config.cudaSupport` when choosing default values. It's perfectly consistent with the current semantics to ignore `config.cudaSupport` when the user explicitly passes (in `callPackage` or `.override`) something like `GPU_API = "opencl"`, because then they explicitly opt out of the "defaults".

So in terms of the existing derivation, I think the behaviour I expect is something like this:

```nix
{
  config,
  packages ? {
    ...,
    GPU ? (extraCmakeFlags.GPU_API or null != null)
  },
  extraCmakeFlags ? {
    GPU_API ? if config.cudaSupport then "cuda" else if config.rocmSupport then "hip" else "opencl"
  },
  overrideStdenv ? if (extraCmakeFlags.GPU_API or null) == "cuda then cudaPackages.backendStdenv else stdenv,
  ...
}:
assert (extraCmakeFlags.GPU_API or null != null) -> (packages.GPU or false);
assert (extraCmakeFlags.GPU_API or null == "cuda") -> (overrideStdenv is compatible with nvcc);
...
```

Regarding the last (optional) assert, `cudaPackages` currently doesn't expose a function to test stdenv compatibility but maybe it should; the data is there in `nvccCompatibleToolchains` if I remember the attribute name correctly
