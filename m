From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lammps: Use cudaPackages.backendStdenv if needed
Date: Sat, 28 Dec 2024 16:52:41 +0000
Message-ID: <366528.c2564379023@nixpkgs.nixlore.dev>
In-Reply-To: <366528@nixpkgs.nixlore.dev>
References: <366528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366528#issuecomment-2564379023
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please tell me how to fill this table and I'll consider implementing what you think makes sense:

| `config.cudaSupport` | `packages.GPU` | `extraCmakeFlags.GPU_API` | does it make sense? | use `cudaPackages.backendStdenv`? | CMake flags to set
| -------------------- | -------------- | ------------------------- | ------------------- | --------------------------------- | ------------------
|   false(default)     | false(default) |      `opencl`(default)    |                     |                                   |
|      true            | false(default) |      `opencl`(default)    |                     |                                   |
|   false(default)     |    true        |      `opencl`(default)    |                     |                                   |
|      true            |    true        |      `opencl`(default)    |                     |                                   |
|   false(default)     | false(default) |           `cuda`          |                     |                                   |
|      true            | false(default) |           `cuda`          |                     |                                   |
|   false(default)     |    true        |           `cuda`          |                     |                                   |
|      true            |    true        |           `cuda`          |                     |                                   |
|   false(default)     | false(default) |           `hip`           |                     |                                   |
|      true            | false(default) |           `hip`           |                     |                                   |
|   false(default)     |    true        |           `hip`           |                     |                                   |
|      true            |    true        |           `hip`           |                     |                                   |
