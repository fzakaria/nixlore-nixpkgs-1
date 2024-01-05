From: "rickvanprim" <rickvanprim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] bazel_7: init at 7.0.0
Date: Fri, 05 Jan 2024 14:52:38 +0000
Message-ID: <262152.c1878800857@nixpkgs.nixlore.dev>
In-Reply-To: <262152@nixpkgs.nixlore.dev>
References: <262152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262152#issuecomment-1878800857
X-GitHub-Login: rickvanprim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Strum355 I hit a few cases last night during my upgrade to Bazel 7 where things in `actions.run()` is missing `coreutils` and setting `use_default_shell_env=True` fixes it but I'm not sure if that's correct.  Without it, it looks like the command is being run with zero environment (whereas in Bazel 6, the patched `PATH` was still there).  I suspect needing `use_default_shell_env=True` is wrong though because I'm not sure how non-Nix usages would work either without some base amount of `PATH` given how many things assume the presence of `coreutils`.
