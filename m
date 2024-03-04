From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pynvml: remove dependency on cudatoolkit
Date: Mon, 04 Mar 2024 04:38:26 +0000
Message-ID: <293036.c1975685426@nixpkgs.nixlore.dev>
In-Reply-To: <293036@nixpkgs.nixlore.dev>
References: <293036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293036#issuecomment-1975685426
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review shows an error (though likely unrelated to this patch, see  #293168)

``console
error: builder for '/nix/store/c9n98yaxb9hlxkln5z5j0jzfdlvyhjlr-python3.12-pynvml-11.5.0.drv' failed with exit code 1;
       last 10 log lines:
       >     return get_versions()["version"]
       >            ^^^^^^^^^^^^^^
       >   File "/build/pynvml-11.5.0/versioneer.py", line 1412, in get_versions
       >     cfg = get_config_from_root(root)
       >           ^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/build/pynvml-11.5.0/versioneer.py", line 342, in get_config_from_root
       >     parser = configparser.SafeConfigParser()
       >              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       > AttributeError: module 'configparser' has no attribute 'SafeConfigParser'. Did you mean: 'RawConfigParser'?
       > /nix/store/3qnm3nwjajgqa771dmi2dnwxrw0kzq5m-stdenv-linux/setup: line 1578: pop_var_context: head of shell_variables not a function context
```

`python311Packages.pynvml` builds fine with this change.
