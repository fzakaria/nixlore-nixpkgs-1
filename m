From: "igo95862" <igo95862@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bubblejail: init at 0.9.4.1
Date: Wed, 15 Jan 2025 19:04:49 +0000
Message-ID: <373790.rc1917204397@nixpkgs.nixlore.dev>
In-Reply-To: <373790@nixpkgs.nixlore.dev>
References: <373790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373790#discussion_r1917204397
X-GitHub-Login: igo95862
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bubblejail/env-python.patch b/pkgs/by-name/bu/bubblejail/env-python.patch
> @@ -0,0 +1,11 @@
> +diff --git a/templates/bubblejail_launch_base.py.jinja b/templates/bubblejail_launch_base.py.jinja
> +index af91508..2dc9084 100644
> +--- a/templates/bubblejail_launch_base.py.jinja
> ++++ b/templates/bubblejail_launch_base.py.jinja
> +@@ -1,4 +1,4 @@
> +-#!/usr/bin/python3 -{{ PYTHON_SHEBANG_SHORT_OPTS }}
> ++#!/usr/bin/env python3 -{{ PYTHON_SHEBANG_SHORT_OPTS }}

I don't think this will work without `-S` flag. (`#!/usr/bin/env -S python3 -{{ PYTHON_SHEBANG_SHORT_OPTS }}`) Otherwise it will be treated as one long argument.
