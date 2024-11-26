From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] nixos-rebuild-ng: implement `--target-host`
Date: Tue, 26 Nov 2024 09:37:41 +0000
Message-ID: <359097.rc1858137643@nixpkgs.nixlore.dev>
In-Reply-To: <359097.rc1857475459@nixpkgs.nixlore.dev>
References: <359097@nixpkgs.nixlore.dev> <359097.rc1857475459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359097#discussion_r1858137643
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_models.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_models.py
> @@ -98,3 +111,37 @@ def test_profile_from_name(mock_mkdir: Any) -> None:
> [...]
>      )
>      mock_mkdir.assert_called_once()
> +
> +
> +def test_remote_from_name(monkeypatch: Any, tmpdir: Path) -> None:
> +    monkeypatch.setenv("NIX_SSHOPTS", "")
> +    assert m.Remote.from_arg("user@localhost", None, tmpdir) == m.Remote(
> +        "user@localhost",

Done.
