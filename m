From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add NIS One-Click-Backup
Date: Fri, 09 Feb 2024 14:31:42 +0000
Message-ID: <287497.rc1484400402@nixpkgs.nixlore.dev>
In-Reply-To: <287497.r1872495616@nixpkgs.nixlore.dev>
References: <287497@nixpkgs.nixlore.dev> <287497.r1872495616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287497#discussion_r1484400402
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/backup/nis-one-click-backup/default.nix b/pkgs/applications/backup/nis-one-click-backup/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    hash = "sha256-JbgmfKEpKRj/ph8dkW0IRulmAhk6Dwv/1Z4j3hUgPXk=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    ninja
> +    wrapQtAppsHook
> +    extra-cmake-modules

Just as a note, not a requirement for me: Should perhaps be moved to `buildInputs` (`strictDeps = true` will break this here), but most of Nixpkgs puts it in `nativeBuildInputs` and doesn't enforce `strictDeps` yet… So I guess it's okay to leave it here.
