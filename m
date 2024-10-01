From: "stefan-bordei" <stefan-bordei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rke2: refactor update-script and update rke2 channel versions
Date: Tue, 01 Oct 2024 17:08:07 +0000
Message-ID: <344692.rc1783214598@nixpkgs.nixlore.dev>
In-Reply-To: <344692.patch.7174e0a62765@nixpkgs.nixlore.dev>
References: <344692@nixpkgs.nixlore.dev> <344692.patch.7174e0a62765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344692#discussion_r1783214598
X-GitHub-Login: stefan-bordei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/rke2/update-script.sh b/pkgs/applications/networking/cluster/rke2/update-script.sh
> @@ -1,49 +1,41 @@
> [...]
> +KUBERNETES_EOL=$(curl -sS --fail https://endoflife.date/api/kubernetes/${KUBERNETES_CYCLES}.json | yq ".eol")
> 
>  FAKE_HASH="sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="
> 
>  cat << EOF > "${WORKDIR}/${CHANNEL_NAME}/versions.nix"
>  {
>    rke2Version = "${RKE2_VERSION}";
> -  rke2RepoSha256 = "${RKE2_REPO_SHA256}";

`builder.nix` does reference `rke2RepoSha256` in `fetchgit` when getting the `src` so I think removing this will break it no?
(same goes for all the version.nix files under each release dir.
