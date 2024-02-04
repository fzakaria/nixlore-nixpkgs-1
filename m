From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avisynthplus: init at 3.7.3
Date: Sun, 04 Feb 2024 14:44:04 +0000
Message-ID: <286292.rc1477336844@nixpkgs.nixlore.dev>
In-Reply-To: <286292.patch.860a51428891@nixpkgs.nixlore.dev>
References: <286292@nixpkgs.nixlore.dev> <286292.patch.860a51428891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286292#discussion_r1477336844
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/avisynthplus/package.nix b/pkgs/by-name/av/avisynthplus/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  nativeBuildInputs = [ cmake ];
> +
> +  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
> +
> +  meta = with lib; {
> +    description = "AviSynth with improvements";
> +    homepage = "https://avs-plus.net/";
> +    changelog = "https://github.com/AviSynth/AviSynthPlus/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/AviSynth/AviSynthPlus/releases/tag/${finalAttrs.src.rev}";
```

This is better because it can be used in cases of unstable, untagged releases.
