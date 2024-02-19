From: "Strum355" <Strum355@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bazel 7 PATH issues
Date: Mon, 19 Feb 2024 15:02:14 +0000
Message-ID: <289505.c1952633835@nixpkgs.nixlore.dev>
In-Reply-To: <289505@nixpkgs.nixlore.dev>
References: <289505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289505#issuecomment-1952633835
X-GitHub-Login: Strum355
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the `action_path` patch is imo a double edged sword. In one sense, it (usually) hid the fact that `--action_env=PATH=...` isnt always propagated due to `use_default_shell_env` being generally set to False for various historical (aka no longer relevant) reasons[1], by containing the most likely set of binaries one would need. The flip side being its completely non-obvious why things aren't picking up your specifically set action_env PATH, or how to address it (do I patch a rule? do I patch the bazel derivation? does a user even know where to start looking?). 

I would almost be tempted to default `use_default_shell_env` to True instead of False that it is today, but it may have unexpected knock-on effects to actions that start seeing the "few OS-dependent variables". https://github.com/bazelbuild/bazel/blob/1cbf09dd45a4bb4cc73ace58ae344bb90e709752/src/main/java/com/google/devtools/build/lib/starlarkbuildapi/StarlarkActionFactoryApi.java#L416

I may have some more thoughts on this, but Id need to formulate them in my mind first :smile: 

[1]: previously, setting `use_default_shell_env` on a rule would result in `env` of the same rule being ignored.
