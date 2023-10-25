From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Wed, 25 Oct 2023 23:06:58 +0000
Message-ID: <263048.rc1372404939@nixpkgs.nixlore.dev>
In-Reply-To: <263048.rc1372403957@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev> <263048.rc1372403957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#discussion_r1372404939
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/0000-strip-and-replace-ptxas.patch b/pkgs/development/python-modules/openai-triton/0000-strip-and-replace-ptxas.patch
> @@ -0,0 +1,57 @@
> [...]
> +             contents += [hashlib.md5(f.read()).hexdigest()]
> +-    # ptxas version
> +-    try:
> +-        ptxas_version = hashlib.md5(subprocess.check_output(["ptxas", "--version"])).hexdigest()
> +-    except Exception:
> +-        ptxas_version = ''
> +-    return '-'.join(triton.__version__) + '-' + ptxas_version + '-' + '-'.join(contents)
> ++    return '-'.join(triton.__version__) + '-@ptxas_version@' + '-' + '-'.join(contents)

Yes, but the project itself forces a ptxas download when building, so we shouldn't expect that try block to ever get to except.
I'm more surprised it doesn't outright error.
