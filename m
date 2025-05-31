From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Sat, 31 May 2025 21:11:46 +0000
Message-ID: <379731.rc2118258547@nixpkgs.nixlore.dev>
In-Reply-To: <379731.patch.69534a22570e@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev> <379731.patch.69534a22570e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#discussion_r2118258547
X-GitHub-Login: MattSturgeon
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

1. Should we link to the option?
2. Grammar and phrasing could be improved 

My suggestion could still be improved on, but I think something like this is clearer:

```suggestion
- [{option}`services.ssh.startAgent`](#opt-services.ssh.startAgent), has switched from using `gnome-keyring`, to `gcr_4`. This is due to ssh-agent support being deprecated in the upstream `gnome-keyring` project.
  - {option}`services.ssh.startAgent` will itself be deprecated soon. The new [{option}`services.gnome.gcr-ssh-agent`](#opt-services.gnome.gcr-ssh-agent.enable) options should be used instead.
```

Ideally, we would also link to whether upstream announced the deprecation, assuming there's a sensible place to link to. (E.g. [gcr:67](https://gitlab.gnome.org/GNOME/gcr/-/merge_requests/67) is probably too technical to be worth linking here).

Is it also worth linking to https://github.com/NixOS/nixpkgs/issues/140824 ?
