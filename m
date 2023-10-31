From: "elesiuta" <elesiuta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picosnitch: 0.14.0 -> 1.0.1
Date: Tue, 31 Oct 2023 21:19:37 +0000
Message-ID: <263034.c1788050592@nixpkgs.nixlore.dev>
In-Reply-To: <263034@nixpkgs.nixlore.dev>
References: <263034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263034#issuecomment-1788050592
X-GitHub-Login: elesiuta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 263034` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 
> 2 packages failed to build:
> ```
> creating build/bdist.linux-x86_64/wheel/dash-2.13.0.data/data/share/jupyter/lab/extensions
> error: can't copy 'dash/labextension/dist/dash-jupyterlab.tgz': doesn't exist or not a regular file
> /nix/store/bbxdw4rgwwl3gnajri82yidr1nlsfskf-stdenv-linux/setup: line 1596: pop_var_context: head of shell_variables not a function context
> ```

I think this was caused by dash merging JupyterDash into the main repo when the version was bumped here https://github.com/NixOS/nixpkgs/commit/9bfc61135fa0807bd96091773c8ad072c5c038da. Pull request https://github.com/NixOS/nixpkgs/pull/244072 which also builds the jupyter extension (along with the version bump) should resolve this since I see picosnitch and dash were successfully built here https://github.com/NixOS/nixpkgs/pull/244072#issuecomment-1639047857.
