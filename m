From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vorta: 0.9.1 -> 0.10.3
Date: Mon, 06 Jan 2025 14:13:15 +0000
Message-ID: <370650.rc1904201275@nixpkgs.nixlore.dev>
In-Reply-To: <370650.patch.479fe8d5806f@nixpkgs.nixlore.dev>
References: <370650@nixpkgs.nixlore.dev> <370650.patch.479fe8d5806f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370650#discussion_r1904201275
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/backup/vorta/default.nix b/pkgs/applications/backup/vorta/default.nix
> @@ -78,15 +78,18 @@ python3Packages.buildPythonApplication rec {
> [...]
> +  disabledTestPaths =
> +    [
> +      # QObject::connect: No such signal QPlatformNativeInterface::systemTrayWindowChanged(QScreen*)    "tests/test_excludes.py"
> +      "tests/integration"
> +      "tests/unit"
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isLinux [
> +      "tests/network_manager/test_darwin.py"

Could you please add a comment about the failure reason please ?

Oh, the name is pretty obsious... Maybe still add `# Darwin-only test`
