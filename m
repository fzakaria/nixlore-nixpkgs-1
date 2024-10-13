From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: add darwin support
Date: Sun, 13 Oct 2024 09:58:20 +0000
Message-ID: <348165.rc1798214087@nixpkgs.nixlore.dev>
In-Reply-To: <348165.patch.94efc3271543@nixpkgs.nixlore.dev>
References: <348165@nixpkgs.nixlore.dev> <348165.patch.94efc3271543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348165#discussion_r1798214087
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/signal-desktop-darwin.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/signal-desktop-darwin.nix
> @@ -0,0 +1,63 @@
> [...]
> +    description = "Private, simple, and secure messenger";
> +    longDescription = ''
> +      Signal Desktop is an Electron application that links with your
> +      "Signal Android" or "Signal iOS" app.
> +    '';
> +    homepage = "https://signal.org/";
> +    downloadPage = "https://signal.org/download/macos/";
> +    changelog = with finalAttrs; "https://github.com/signalapp/Signal-Desktop/releases/tag/v${version}";

This is absolutely not needed and even longer... let's keep it simple:
```suggestion
    changelog = "https://github.com/signalapp/Signal-Desktop/releases/tag/v${finalAttrs.version}";
```
