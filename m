From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: generalize and refactor setup hooks
Date: Thu, 18 Jan 2024 21:21:49 +0000
Message-ID: <281576.rc1457990053@nixpkgs.nixlore.dev>
In-Reply-To: <281576.rc1457602266@nixpkgs.nixlore.dev>
References: <281576@nixpkgs.nixlore.dev> <281576.rc1457602266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281576#discussion_r1457990053
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/setup-hooks/auto-fix-elf-files.sh b/pkgs/development/cuda-modules/setup-hooks/auto-fix-elf-files.sh

Anyway I meant smth like
```
[[ test we ve never set the hook before ]] || exit 0

echo "Sourcing elf whatever hook" >&2

# Idk if we have to do this
declare -ga fixupDynamicElfHooks

preFixupPhases+=( fixupDynamicElfPhase )
fixupDynamicElfPhase() {
  [[ -z "${dontFixupDynamicElf-}" ]] || exit 0
  echo "Executing fixupDynamicElfPhase" >&2
  runHook preFixupDynamicElf
  while ... ; do
    runHook fixupDynamicElfHook "$path"
  done < <( ... )
  runHook postFixupDynamicElf
}
```
and
```
fixupDynamicElfHook+=( addDriverRunpath )
addDriverRunpath() {
  # ...
}
```
EDIT: eh, `preFixupPhases` is probably wrong, we really want to apply this later after the fixup...
EDIT2: your solution definitely has the benefit of being understandable without extra context, unlike the setup hook stuff which I clearly do not understand
