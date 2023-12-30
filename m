From: "edude03" <edude03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kubernetes-helm defaults to kubeVersion v1.20.0
Date: Sat, 30 Dec 2023 11:19:03 +0000
Message-ID: <277657.c1872508021@nixpkgs.nixlore.dev>
In-Reply-To: <277657@nixpkgs.nixlore.dev>
References: <277657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277657#issuecomment-1872508021
X-GitHub-Login: edude03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great timing! I just ran into this issue not to long ago but I'm unsure how
to resolve it.

(On mobile so I'm going from memory) there is a hard coded version in the
helm versions.go or something like that, that can be overridden at build
time. Presumably the helm team does override it. We can of course override
it as well but I'm unsure how we can keep it up to date.

It would be a 1 line patch to fix it for now but my question is, is there
an automated way to keep it at the same version as whatever the helm team
uses

On Sat, Dec 30, 2023 at 02:52 acelinkio ***@***.***> wrote:

> Describe the bug
>
> Helm defaults to a kubeVersion 1.20.0, which is 3 years old.
> Steps To Reproduce
>
> Steps to reproduce the behavior:
>
>    1. nix-shell -p kubernetes-helm
>    2. helm template argocd argo-cd --repo
>    https://argoproj.github.io/argo-helm
>    3. Returns Error: chart requires kubeVersion: >=1.23.0-0 which is
>    incompatible with Kubernetes v1.20.0
>
> Expected behavior
>
> Would expect that helm defaults to a kubeVersion that is apart of the
> supported Kubernetes compatibility. helm 3.12 should support something
> similar to kubeVersion 1.25 accorsing to their version skew,
> https://helm.sh/docs/topics/version_skew/. The last version of helm to
> officially support 1.20 was 5 minor version ago
> Screenshots Additional context
>
> Unclear where this default version is being defined. Downloading the
> corresponding binary directly from get.helm.sh (example:
> https://get.helm.sh/helm-v3.13.2-linux-amd64.tar.gz) does not encounter
> this issue
> Notify maintainers
>
> @rlupton20 <https://github.com/rlupton20> @edude03
> <https://github.com/edude03> @saschagrunert
> <https://github.com/saschagrunert> @Frostman <https://github.com/Frostman>
> @diegobfernandez <https://github.com/diegobfernandez> @techknowlogick
> <https://github.com/techknowlogick>
> Metadata
>
> Please run nix-shell -p nix-info --run "nix-info -m" and paste the result.
>
> nix-shell -p nix-info --run "nix-info -m" - system: `"x86_64-linux"` - host os: `Linux 5.15.133.1-microsoft-standard-WSL2, NixOS, 23.11 (Tapir), 23.11.20231210.781e2a9` - multi-user?: `yes` - sandbox: `yes` - version: `nix-env (Nix) 2.18.1` - channels(nixos): `""` - channels(root): `"nixos-23.05, nixos-wsl"` - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
>
> ------------------------------
>
> Add a 👍 reaction
> <https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/>
> to issues you find important
> <https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc>
> .
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/277657>, or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AADYXEYL276IOZBAFG6KKC3YL6T23AVCNFSM6AAAAABBHJMYN2VHI2DSMVQWIX3LMV43ASLTON2WKOZSGA3DANRUGQ4DSNQ>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
