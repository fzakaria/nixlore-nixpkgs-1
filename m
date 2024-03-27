From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcu: init at 2024.001n
Date: Wed, 27 Mar 2024 20:19:18 +0000
Message-ID: <287775.rc1541974751@nixpkgs.nixlore.dev>
In-Reply-To: <287775.rc1541844691@nixpkgs.nixlore.dev>
References: <287775@nixpkgs.nixlore.dev> <287775.rc1541844691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287775#discussion_r1541974751
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rc/rcu/package.nix b/pkgs/by-name/rc/rcu/package.nix
> @@ -0,0 +1,141 @@
> [...]
> +, system-config-printer
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "rcu";
> +  version = "2024.001m";
> +
> +  format = "other";

The intended build system is a Makefile, which builds a venv & runs [`pyinstaller`](https://pyinstaller.org/) to produce a self-contained binary:
```make
	(${PYTHON} -m venv venv || ${PYTHON} -m venv venv --without-pip)
	. venv/bin/activate; \
	pip install --upgrade pip; \
	pip install -r src/requirements.txt; \
	pip install -r src/requirements2.txt

# ...

ifeq ($(UNAME), Linux)
	. venv/bin/activate; \
	pyinstaller \
	  --hiddenimport PySide2.QtXml \
	  --hiddenimport charset_normalizer.md__mypyc \
	  --add-data "./src/views:views" \
	  --add-data "./src/panes:panes" \
	  --add-data "./src/model/pens/pencil_textures_linear:model/pens/pencil_textures_linear" \
	  --add-data "./src/model/pens/pencil_textures_log:model/pens/pencil_textures_log" \
	  --add-data "./src/model/pens/paintbrush_textures_log:model/pens/paintbrush_textures_log" \
	  --add-data "./src/licenses:licenses" \
	  --add-data "./src/version.txt:." \
	  --add-data "./recovery_os_build:recovery_os_build" \
	  --add-data "./icons:icons" \
	  --copy-metadata pikepdf \
	  --onefile \
	  --name RCU \
	  --console \
	  src/main.py; \
	deactivate
endif
```

I couldn't get that to work easily, and I don't see much benefit in doing that in our situation anyway, so I'm skipping the bundling & make it run from `$out/share/rcu`.
