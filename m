From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Thu, 26 Oct 2023 01:22:44 +0000
Message-ID: <263048.rc1372468382@nixpkgs.nixlore.dev>
In-Reply-To: <263048.rc1372403957@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev> <263048.rc1372403957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#discussion_r1372468382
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

I'll just remove that part of the patch and work on a more comprehensive change on another PR, along with torch, which I think I'm going to split up like we do with blender.
