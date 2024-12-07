From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] timeshift: fix string substitution during the `patchPhase`
Date: Sat, 07 Dec 2024 13:27:21 +0000
Message-ID: <362799.rc1874416417@nixpkgs.nixlore.dev>
In-Reply-To: <362799.rc1874416039@nixpkgs.nixlore.dev>
References: <362799@nixpkgs.nixlore.dev> <362799.rc1874416039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362799#discussion_r1874416417
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/backup/timeshift/unwrapped.nix b/pkgs/applications/backup/timeshift/unwrapped.nix
> @@ -26,17 +26,20 @@ stdenv.mkDerivation rec {
> [...]
>      substituteInPlace ./src/Utility/IconManager.vala \
> -      --replace "/usr/share" "$out/share"
> +      --replace-fail "/usr/share" "$out/share"
> +
> +    # Substitute app_command to look for the `timeshift-gtk` in the same directory as the executed `timeshift-launcher`.
> +    # Substitute the `pkexec ...` as a hack to run a GUI application like Timeshift as root without setting up the corresponding pkexec policy.
> +    substituteInPlace ./src/timeshift-launcher \
> +      --replace-fail "app_command='timeshift-gtk'" ${lib.escapeShellArg ''app_command="$(realpath "$(dirname "$0")")/timeshift-gtk"''} \

Then, we'll need to substitute again in `wrapper.nix`, as `$out` changes after wrapping.
