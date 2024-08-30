From: "judgeNotFound" <judgeNotFound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-zulip-bridge: init at 0.4.1
Date: Fri, 30 Aug 2024 09:01:43 +0000
Message-ID: <337953.rc1738254757@nixpkgs.nixlore.dev>
In-Reply-To: <337953.rc1734915038@nixpkgs.nixlore.dev>
References: <337953@nixpkgs.nixlore.dev> <337953.rc1734915038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337953#discussion_r1738254757
X-GitHub-Login: judgeNotFound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/matrixzulipbridge/default.nix b/pkgs/development/python-modules/matrixzulipbridge/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  pname = "MatrixZulipBridge";
> +  version = "0.4.1";
> +
> +  disabled = pythonOlder "3.10";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = lib.fakeSha256;

```bash
➜  MatrixZulipBridge git:(package/MatrixZulipBridge) nix-build -A matrixzulipbridge
error: attribute 'matrixzulipbridge' in selection path 'matrixzulipbridge' not found
```

It does not work :( is there anything that I need to add additionally to the `package.nix` and `python-packages.nix`?
