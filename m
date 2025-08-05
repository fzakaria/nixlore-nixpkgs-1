From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mcsmanager: init at 10.7.1; mcsmanager-zip-tools: init at 1.0; mcsmanager-pty: init at 1.5.1
Date: Tue, 05 Aug 2025 12:04:50 +0000
Message-ID: <421595.rc2254143665@nixpkgs.nixlore.dev>
In-Reply-To: <421595.patch.e29caa79d221@nixpkgs.nixlore.dev>
References: <421595@nixpkgs.nixlore.dev> <421595.patch.e29caa79d221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421595#discussion_r2254143665
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcsmanager/package.nix b/pkgs/by-name/mc/mcsmanager/package.nix
> @@ -0,0 +1,194 @@
> [...]
> +      substituteInPlace daemon/src/const.ts \
> +        --replace-fail "@ptyPath@" "${lib.getExe mcsmanager-pty}" \
> +        --replace-fail "@zipToolsPath@" "${lib.getExe mcsmanager-zip-tools}"
> +
> +      substituteInPlace daemon/src/service/version.ts \
> +        --replace-fail "@daemonVersion@" "$(${lib.getExe jq} -r .version < daemon/package.json)"
> +
> +      cd daemon

We should probably use sourceRoot instead
