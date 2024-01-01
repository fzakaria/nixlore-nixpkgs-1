From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mu-editor: init at 1.1.0-alpha.2
Date: Mon, 01 Jan 2024 19:42:24 +0000
Message-ID: <277443.rc1439076307@nixpkgs.nixlore.dev>
In-Reply-To: <277443.patch.b44a03e75499@nixpkgs.nixlore.dev>
References: <277443@nixpkgs.nixlore.dev> <277443.patch.b44a03e75499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277443#discussion_r1439076307
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/mu/default.nix b/pkgs/applications/editors/mu/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +let
> +  python = python3.override {
> +    packageOverrides = self: super: {
> +      pyqt5 = super.pyqt5.override { withSerialPort = true; };
> +    };
> +  };
> +  python3Packages = python.pkgs;

```suggestion
  py = python3.override {
    packageOverrides = self: super: {
      pyqt5 = super.pyqt5.override { withSerialPort = true; };
    };
  };
```
We shouldn't alias actual variables that exist under pkgs.
