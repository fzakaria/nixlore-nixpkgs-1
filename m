From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.urwid-satext: init at 0.8.0-unstable-2023-04-08
Date: Sun, 15 Jun 2025 06:26:14 +0000
Message-ID: <404373.rc2147455184@nixpkgs.nixlore.dev>
In-Reply-To: <404373.patch.d65dcb5da828@nixpkgs.nixlore.dev>
References: <404373@nixpkgs.nixlore.dev> <404373.patch.d65dcb5da828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404373#discussion_r2147455184
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/urwid-satext/default.nix b/pkgs/development/python-modules/urwid-satext/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  dependencies = [
> +    urwid
> +  ];
> +
> +  pythonImportsCheck = [
> +    "urwid_satext"
> +  ];
> +

Does this package have tests?
- If so, add `nativeCheckInputs = [ pytestCheckHook ];`
- otherwise, explicitly add:
```
# No tests
doCheck = false;
```
