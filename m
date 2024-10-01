From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rke2: refactor update-script and update rke2 channel versions
Date: Tue, 01 Oct 2024 20:56:15 +0000
Message-ID: <344692.rc1783523671@nixpkgs.nixlore.dev>
In-Reply-To: <344692.rc1783214598@nixpkgs.nixlore.dev>
References: <344692@nixpkgs.nixlore.dev> <344692.rc1783214598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344692#discussion_r1783523671
X-GitHub-Login: h7x4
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

I think this should be fine - all instances of `rke2RepoSha256` I could find have been replaced by `rke2TarballHash`, including the one in `fetchgit` (which has now been replaced by `fetchzip`). I'll mark it as resolved.
