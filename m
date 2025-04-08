From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] simplenote: init at version 2.22.2
Date: Tue, 08 Apr 2025 20:00:56 +0000
Message-ID: <373955.rc2033937126@nixpkgs.nixlore.dev>
In-Reply-To: <373955.patch.7cb83a9460e6@nixpkgs.nixlore.dev>
References: <373955@nixpkgs.nixlore.dev> <373955.patch.7cb83a9460e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373955#discussion_r2033937126
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simplenote/package.nix b/pkgs/by-name/si/simplenote/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  meta = with lib.licenses; {
> +    description = "The simplest way to keep notes";
> +    homepage = "https://github.com/Automattic/simplenote-electron";
> +    license = gpl2Plus;
> +    platforms = [ "x86_64-linux" ];
> +    maintainers = with maintainers; [ josephfinlayson ];
> +    changelog = "https://github.com/Automattic/simplenote-electron/releases/tag/v${version}/RELEASE-NOTES.md";
> +  };

```suggestion
  meta = {
    description = "The simplest way to keep notes";
    homepage = "https://github.com/Automattic/simplenote-electron";
    license = lib.licenses.gpl2Plus;
    platforms = [ "x86_64-linux" ];
    maintainers = with lib.maintainers; [ josephfinlayson ];
    changelog = "https://github.com/Automattic/simplenote-electron/releases/tag/v${version}/RELEASE-NOTES.md";
  };
```
