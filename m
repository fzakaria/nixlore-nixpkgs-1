From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: init at 8.1.1
Date: Wed, 26 Mar 2025 05:49:36 +0000
Message-ID: <362414.c2753313173@nixpkgs.nixlore.dev>
In-Reply-To: <362414@nixpkgs.nixlore.dev>
References: <362414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362414#issuecomment-2753313173
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I tested 8.1.1 from this PR on two of projects I maintain ( [bant](https://github.com/hzeller/bant) and [verible](https://github.com/chipsalliance/verible)), both of which are compatible with a wide range of bazel versions from 6.5.0 to 8.1.1.

 * One thing I noticed: the `enableNixHacks` patch does not apply cleanly, so this PR currently only builds in the configuration without. So currently using `bazel_8` when building nix packages does not work as nix-package building is enabling that hack. So only compiled my projects locally with a fresh 8.1.1 build ( `cd my_project; /nix/store/nyc8b16lkh434bqbmnb51ipwl392irkq-bazel-8.1.1/bin/bazel build -c opt ...` )
 * Projects that use 8.1.x seem to implicitly upgrade `rules_cc` to some newer version, or start using `rules_cc` to run the compiler.  In any case, that `rules_cc` is not new enough to contain the patch that makes them nix-compatible ( https://github.com/bazelbuild/rules_cc/pull/306 ) which is not in a released version yet.
 
 So I can _only_ use 8.1.1 from this PR on these projects if I force upgrading to a working `rules_cc` version by adding the following to my projects' `MODULE.bazel`
 
```Python
bazel_dep(name = "rules_cc", version = "0.1.1")
git_override(
    module_name = "rules_cc",
    commit = "d74915024017250e46d95e91a3defc34174effe0",  # get commit of rules_cc PR 306
    remote = "https://github.com/bazelbuild/rules_cc",
)
```

With that, both `bant` and `verible` build.

I wonder if in the 8.1.1 somewhere has its MODULE.bazel that  loads some older `rules_cc`, and maybe we can patch it up to contain that override for it to work ?
