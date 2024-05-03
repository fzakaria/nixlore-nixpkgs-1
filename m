From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.netbox-plugin-prometheus-sd: init at 1.1.1
Date: Fri, 03 May 2024 11:53:44 +0000
Message-ID: <307786.c2092850901@nixpkgs.nixlore.dev>
In-Reply-To: <307786@nixpkgs.nixlore.dev>
References: <307786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307786#issuecomment-2092850901
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I know why the import check doesn't work for Python3.11, NetBox is packaged as an Python application, and not as a Python module, so when you put `netbox` in the function arguments, the package gets picked up from the toplevel, and not from `python312Packages`. So NetBox depends on django for Python3.11, which Python3.12 cannot import (because it only has `/nix/store/...-django-4.2.11/lib/python3.11`).

In practice, this shouldn't matter, since the NixOS module only picks the plugins from the correct package set, but it would be nice to not have broken packages. Is there a way to add Python modules for a specific Python version?
