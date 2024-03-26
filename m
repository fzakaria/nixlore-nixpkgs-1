From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbqa: 1.8.4 -> 1.8.5
Date: Tue, 26 Mar 2024 13:29:10 +0000
Message-ID: <299165.c2020434048@nixpkgs.nixlore.dev>
In-Reply-To: <299165@nixpkgs.nixlore.dev>
References: <299165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299165#issuecomment-2020434048
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One test is failing on x86_64-linux

```
    Differences (jupytext --diff {src} {out}) are:
    {diff}
    Please either:
    - open {src} in a text editor, make sure it is up to date, and save it,
    - or delete {src} if not up to date,
    - or increase check margin by adding, say,
    outdated_text_notebook_margin = 5  # default is 1 (second)
    to your jupytext.toml file
                            """.format(
                                    ts_mismatch=ts_mismatch,
                                    src=inputs.path,
                                    out=outputs.path,
                                    diff=diff,
                                ),
                            )
E                           tornado.web.HTTPError: HTTP 400: Bad Request (notebook.ipynb (last modified 2024-03-26 12:58:54.602161+00:00) is more recent than notebook.py (last modified 2024-03-26 12:58:53.533142+00:00)
E                           
E                           Differences (jupytext --diff notebook.py notebook.ipynb) are:
E                           --- notebook.py
E                           +++ notebook.ipynb
E                           @@ -14,3 +14,5 @@
E                            
E                            # A short notebook
E                            
E                           +# New cell
E                           +
E                           Please either:
E                           - open notebook.py in a text editor, make sure it is up to date, and save it,
E                           - or delete notebook.py if not up to date,
E                           - or increase check margin by adding, say,
E                           outdated_text_notebook_margin = 5  # default is 1 (second)
E                           to your jupytext.toml file
E                                                   )
/nix/store/n2d3ys68malq3wr5ajwhhjkzfplk8ig1-python3.11-jupytext-1.16.1/lib/python3.11/site-packages/jupytext/contentsmanager.py:344: HTTPError
------------------------------ Captured log call -------------------------------
WARNING  traitlets:contentsmanager.py:329 notebook.ipynb (last modified 2024-03-26 12:58:54.602161+00:00) is more recent than notebook.py (last modified 2024-03-26 12:58:53.533142+00:00)
WARNING  traitlets:manager.py:740 Notebook notebook.ipynb is not trusted
WARNING  traitlets:contentsmanager.py:329 notebook.ipynb (last modified 2024-03-26 12:58:54.602161+00:00) is more recent than notebook.py (last modified 2024-03-26 12:58:53.533142+00:00)
WARNING  traitlets:manager.py:740 Notebook notebook.ipynb is not trusted
=========================== short test summary info ============================
FAILED tests/integration/contents_manager/test_contentsmanager.py::test_outdated_text_notebook - tornado.web.HTTPError: HTTP 400: Bad Request (notebook.ipynb (last modified...
================= 1 failed, 2893 passed, 134 skipped in 20.70s =================
/nix/store/c8dj731bkcdzhgrpawhc8qvdgls4xfjv-stdenv-linux/setup: line 1578: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/a838qcv6wa3f5dr0a728lgpgdlmwwmrj-python3.11-jupytext-1.16.1.drv' failed with exit code 1;
```
