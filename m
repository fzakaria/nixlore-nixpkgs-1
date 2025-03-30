From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] field-monitor: init at 49.1
Date: Sun, 30 Mar 2025 19:52:57 +0000
Message-ID: <392984.rc2020239113@nixpkgs.nixlore.dev>
In-Reply-To: <392984.patch.aaacd1509fc4@nixpkgs.nixlore.dev>
References: <392984@nixpkgs.nixlore.dev> <392984.patch.aaacd1509fc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392984#discussion_r2020239113
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/field-monitor/package.nix b/pkgs/by-name/fi/field-monitor/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/de.capypara.FieldMonitor --prefix PATH ':' "$out/libexec"
> +  '';
> +
> +  nativeBuildInputs = [
> +    glib
> +    gtk4

You don't need to duplicate `buildInputs` over `nativeBuildInputs`. Can you remove the duplicated entries?
