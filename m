From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autoAddDriverRunpathHook: init
Date: Tue, 19 Mar 2024 18:27:31 +0000
Message-ID: <297212.rc1530889434@nixpkgs.nixlore.dev>
In-Reply-To: <297212.r1947058878@nixpkgs.nixlore.dev>
References: <297212@nixpkgs.nixlore.dev> <297212.r1947058878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297212#discussion_r1530889434
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autoAddDriverRunpathHook/auto-add-driver-runpath-hook.sh b/pkgs/by-name/au/autoAddDriverRunpathHook/auto-add-driver-runpath-hook.sh
> @@ -0,0 +1,34 @@
> [...]
> +elfHasDynamicSection() {
> +    patchelf --print-rpath "$1" >& /dev/null
> +}
> +
> +autoAddDriverRunpathPhase() (
> +  local outputPaths
> +  mapfile -t outputPaths < <(for o in $(getAllOutputNames); do echo "${!o}"; done)
> +  find "${outputPaths[@]}" -type f -print0  | while IFS= read -rd "" f; do

```suggestion
  find "${outputPaths[@]}" -type f -print0 | while IFS= read -rd "" f; do
```
nit
