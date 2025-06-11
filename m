From: "paumr" <paumr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] init: icann-rdap
Date: Wed, 11 Jun 2025 17:23:33 +0000
Message-ID: <415265.c2963617268@nixpkgs.nixlore.dev>
In-Reply-To: <415265@nixpkgs.nixlore.dev>
References: <415265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415265#issuecomment-2963617268
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RossSmyth
Yes, this is what sandboxing is striving for, however due to the darwin/linux differences the implementation of sandboxing differs.
A major difference for example is that the linux implementation uses cgroups, the darwin implementation does not.

As you can see in the build-logs you posted, all the linux builds work as expected, only the darwin builds fail. This can mean:
- there is an incompatibility with nix
- there is an issue with their build setup
- there is an issue with your build setup

Now let's assume the build-machines are not the cause:
As we can see in the logs, the build itself runs fine, it's the tests which are causing the issues.
Concretely there are temporary directories created and passed via `XDG_CACHE_HOME` and `XDG_CONFIG_HOME` in the function I referenced.
https://github.com/icann/icann-rdap/blob/376f1bcd4ce00d19c44aa318473491b7d78ac395/icann-rdap-cli/src/dirs/fcbs.rs#L114

On `dir::init()`, in mentioned function, this line is executed:
https://github.com/icann/icann-rdap/blob/376f1bcd4ce00d19c44aa318473491b7d78ac395/icann-rdap-cli/src/dirs/project.rs#L24

Which tries to create a directory in `$HOME/Library/Application Support/_project_path`. Why? Because darwin does not use `$XDG_CONFIG_HOME`.
https://docs.rs/directories/latest/directories/struct.ProjectDirs.html#method.config_dir

<inx>Means this is an upstream bug in their development setup.</ins>

Thus, to mitigate this issue, we do want to set `writableTmpDirAsHomeHook` **but** we want to declare it in `nativeCheckInputs`.
This way the build itself still runs without a writable `$HOME`.

Thus, we solved this issue, can you rerun the Mac builds to confirm that my diagnosis is right & approve this PR?
I will escalate this issue upstream.
