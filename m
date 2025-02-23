From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] py7zr: init at 0.22.0; pyppmd: init at 1.1.1; pybcj: init at 1.0.3; multivolumefile: init at 0.2.3; inflate64: init at 1.0.1
Date: Sun, 23 Feb 2025 20:31:13 +0000
Message-ID: <384329.rc1966877200@nixpkgs.nixlore.dev>
In-Reply-To: <384329.rc1966865884@nixpkgs.nixlore.dev>
References: <384329@nixpkgs.nixlore.dev> <384329.rc1966865884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384329#discussion_r1966877200
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py7zr/default.nix b/pkgs/development/python-modules/py7zr/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +  };
> +
> +  postPatch = ''
> +    # Replace inaccessible mirror (qt.mirrors.tds.net):
> +    # (upstream PR: https://github.com/miurahr/py7zr/pull/637)
> +    substituteInPlace tests/test_concurrent.py \
> +        --replace-fail 'http://qt.mirrors.tds.net/qt/' \
> +                       'https://download.qt.io/'

I slightly preferred the previous indentation myself. But then I'm not too familiar with how substitutes are typically formatted in nixpkgs, so I implemented it as suggested :).
