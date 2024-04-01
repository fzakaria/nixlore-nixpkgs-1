From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.infercnv: fixed build
Date: Mon, 01 Apr 2024 12:48:44 +0000
Message-ID: <300536.c2029706453@nixpkgs.nixlore.dev>
In-Reply-To: <300536@nixpkgs.nixlore.dev>
References: <300536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300536#issuecomment-2029706453
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The two Python scripts are not included in the package as the "scripts" folder is in the .Rbuildignore:

https://github.com/broadinstitute/infercnv/blob/cca1b6f9fba95075c8e83677eb88fea005234cf1/.Rbuildignore#L29

I'm a bit confused as to why Python is needed at all for installation?

Trying to patch the scripts with:

```
    infercnv = old.infercnv.overrideAttrs (attrs: {
      postPatch = "
        patchShebangs scripts/check_matrix_format.py
        patchShebangs scripts/gtf_to_position_file.py
      ";
    });

```

shows 

```
Running phase: patchPhase
patching script interpreter paths in scripts/check_matrix_format.py
find: 'scripts/check_matrix_format.py': No such file or directory
patching script interpreter paths in scripts/gtf_to_position_file.py
find: 'scripts/gtf_to_position_file.py': No such file or directory
```

so I've put Python3 in the nativeBuildInputs only.
