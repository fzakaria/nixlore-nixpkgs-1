From: "Richienb" <Richienb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_conda_4.11.0_=E2=86=92_py312=5F24.11.1-0?=
Date: Fri, 17 Jan 2025 09:52:40 +0000
Message-ID: <374495.c2597848256@nixpkgs.nixlore.dev>
In-Reply-To: <374495@nixpkgs.nixlore.dev>
References: <374495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374495#issuecomment-2597848256
X-GitHub-Login: Richienb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MVP to use current version of conda:

1. Copy the code from https://www.jaakkoluttinen.fi/blog/conda-on-nixos/ ([archived](https://web.archive.org/web/20250117082606/https://www.jaakkoluttinen.fi/blog/conda-on-nixos/)), and make replacements, saving as `conda.nix`:

```diff
-    name = "miniconda-${version}";
-    version = "4.3.11";
-    src = pkgs.fetchurl {
-      url = "https://repo.continuum.io/miniconda/Miniconda3-${version}-Linux-x86_64.sh";
-      sha256 = "1f2g8x1nh8xwcdh09xcra8vd15xqb5crjmpvmc2xza3ggg771zmr";
-    };
+    name = "miniconda-${version}";
+    version = "py312_24.11.1-0";
+    src = pkgs.fetchurl {
+      url = "https://repo.anaconda.com/miniconda/Miniconda3-${version}-Linux-x86_64.sh";
+      sha256 = "636b209b00b6673471f846581829d4b96b9c3378679925a59a584257c3fef5a3";
+    };
```

2. Run `nix-shell conda.nix`, then `conda-install`

3. Finally, you can create environments with `conda create -n test1`

4. To activate an environment, use `source activate test1` (`conda activate` requests running `conda init`, which fails).
