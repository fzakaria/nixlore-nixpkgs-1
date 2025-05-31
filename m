From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Sat, 31 May 2025 23:20:10 +0000
Message-ID: <379731.rc2118373528@nixpkgs.nixlore.dev>
In-Reply-To: <379731.rc2118258547@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev> <379731.rc2118258547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#discussion_r2118373528
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -35,3 +35,5 @@
>  
>  - `amdgpu` kernel driver overdrive mode can now be enabled by setting [hardware.amdgpu.overdrive.enable](#opt-hardware.amdgpu.overdrive.enable) and customized through [hardware.amdgpu.overdrive.ppfeaturemask](#opt-hardware.amdgpu.overdrive.ppfeaturemask).
>    This allows for fine-grained control over the GPU's performance and maybe required by overclocking softwares like Corectrl and Lact. These new options replace old options such as {option}`programs.corectrl.gpuOverclock.enable` and {option}`programs.tuxclocker.enableAMD`.
> +
> +- {option}`services.ssh.startAgent`, who was previously using `gnome-keyring`,has been replaced with `gcr_4` due to being deprecated upstream. The option will be equally deprecated in the future and has been replaced with {option}`services.gnome.gcr-ssh-agent.enable`.

> Ideally, we would also link to whether upstream announced the deprecation, assuming there's a sensible place to link to. (E.g. [gcr:67](https://gitlab.gnome.org/GNOME/gcr/-/merge_requests/67) is probably too technical to be worth linking here).

That's the thing, looking at what's been done upstream, the only resource I've found on the deprecation was the relevant upstream PR. I think we should still link to it, even though it might still be a little technical (at least we have some explanation of why this was done).

> Is it also worth linking to #140824 ?

I don't think so, this will be made clear with the commit history itself, as we link the PR number here, and the discussions happening here aren't too relevant on the reason why the change was done in the first place (it's mostly discussions of implementation).

There's also the [commit i was referring to](https://gitlab.gnome.org/GNOME/gnome-keyring/-/commit/25c5a1982467802fa12c6852b03c57924553ba73), in the original post of this PR which could be potentially relevant.
