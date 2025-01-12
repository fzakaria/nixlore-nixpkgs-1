From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nixpkgs: add option to specify Nixpkgs source path
Date: Sun, 12 Jan 2025 21:05:25 +0000
Message-ID: <373201.rc1912536820@nixpkgs.nixlore.dev>
In-Reply-To: <373201.rc1912483819@nixpkgs.nixlore.dev>
References: <373201@nixpkgs.nixlore.dev> <373201.rc1912483819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373201#discussion_r1912536820
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_models.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_models.py
> @@ -4,12 +4,21 @@
> [...]
> +    mock_run.side_effect = [
> +        # with config.nixpkgs.source
> +        subprocess.CompletedProcess([], 0, f"\"{nixpkgs_path}\"\n"),
> +        # without config.nixpkgs.source
> +        subprocess.CompletedProcess([], 1, ""),
> +    ]
> +    assert m.BuildAttr.from_arg(None, None) == m.BuildAttr(str(nixpkgs_path / "nixos"), None)
>      assert m.BuildAttr.from_arg(None, None) == m.BuildAttr("<nixpkgs/nixos>", None)

Done, thank you!
