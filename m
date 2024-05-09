From: "thornycrackers" <thornycrackers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.filedate: init at 3.0
Date: Thu, 09 May 2024 22:04:28 +0000
Message-ID: <309885.rc1596032655@nixpkgs.nixlore.dev>
In-Reply-To: <309885.rc1595671258@nixpkgs.nixlore.dev>
References: <309885@nixpkgs.nixlore.dev> <309885.rc1595671258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309885#discussion_r1596032655
X-GitHub-Login: thornycrackers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/filedate/default.nix b/pkgs/development/python-modules/filedate/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  '';
> +
> +  buildInputs = [ pip ];
> +
> +  propagatedBuildInputs = [ python-dateutil ];
> +
> +  pythonImportsCheck = [ "filedate" ];
> +

So I added this but got the error:
```
error: builder for '/nix/store/m79kf8n0n7lizncdfkc23a9h731rfhlp-python3.11-filedate-3.0.drv' failed with exit code 5;
       last 10 log lines:
       > Check whether the following modules can be imported: filedate
       > Running phase: pytestCheckPhase
       > Executing pytestCheckPhase
       > ============================= test session starts ==============================
       > platform linux -- Python 3.11.9, pytest-8.1.1, pluggy-1.4.0
       > rootdir: /build
       > collected 0 items
       >
       > ============================ no tests ran in 0.00s =============================
       > /nix/store/558iw5j1bk7z6wrg8cp96q2rx03jqj1v-stdenv-linux/setup: line 1579: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/m79kf8n0n7lizncdfkc23a9h731rfhlp-python3.11-filedate-3.0.drv'.

```
How do I add `filedate` package as an input to it's own tests?
