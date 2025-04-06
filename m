From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs-macport: 29.1 -> 29.4
Date: Sun, 06 Apr 2025 20:07:23 +0000
Message-ID: <396416.rc2030253214@nixpkgs.nixlore.dev>
In-Reply-To: <396416.patch.994274e7a567@nixpkgs.nixlore.dev>
References: <396416@nixpkgs.nixlore.dev> <396416.patch.994274e7a567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396416#discussion_r2030253214
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -540,8 +540,12 @@ mkDerivation (finalAttrs: {
> [...]
> -    ];
> +    knownVulnerabilities =
> +      if (lib.hasAttr "knownVulnerabilities" meta) then
> +        meta.knownVulnerabilities
> +      else
> +        lib.optionals (lib.versionOlder version "30") [
> +          "CVE-2024-53920 CVE-2025-1244, please use newer versions such as emacs30"
> +        ];

I think this is better.

```nix
{
  meta = {
    broken = withNativeCompilation && !(stdenv.buildPlatform.canExecute stdenv.hostPlatform);
    knownVulnerabilities = lib.optionals (lib.versionOlder version "30") [
      "CVE-2024-53920 CVE-2025-1244, please use newer versions such as emacs30"
    ];
  } // meta;
}
```
