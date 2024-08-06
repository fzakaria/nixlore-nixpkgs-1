From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kolla: init at 18.1.0
Date: Tue, 06 Aug 2024 11:36:09 +0000
Message-ID: <332693.rc1705382478@nixpkgs.nixlore.dev>
In-Reply-To: <332693.patch.d73d70261f6b@nixpkgs.nixlore.dev>
References: <332693@nixpkgs.nixlore.dev> <332693.patch.d73d70261f6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332693#discussion_r1705382478
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kolla/package.nix b/pkgs/by-name/ko/kolla/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace kolla/image/kolla_worker.py \
> +      --replace "os.path.join(sys.prefix, 'share/kolla')," \
> +      "os.path.join(PROJECT_ROOT, '../../../share/kolla'),"
> +
> +    substituteInPlace test-requirements.txt \
> +      --replace "hacking>=3.0.1,<3.1.0" "hacking"

```suggestion
      --replace-fail "os.path.join(sys.prefix, 'share/kolla')," \
      "os.path.join(PROJECT_ROOT, '../../../share/kolla'),"

    substituteInPlace test-requirements.txt \
      --replace-fail "hacking>=3.0.1,<3.1.0" "hacking"
```
