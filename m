From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntlmlib: init at 0.72
Date: Sun, 10 Mar 2024 15:30:11 +0000
Message-ID: <294582.rc1518880877@nixpkgs.nixlore.dev>
In-Reply-To: <294582.patch.ee76baf01c34@nixpkgs.nixlore.dev>
References: <294582@nixpkgs.nixlore.dev> <294582.patch.ee76baf01c34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294582#discussion_r1518880877
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ntlmlib/default.nix b/pkgs/development/python-modules/ntlmlib/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  patchPhase = ''
> +    # remove references to 'ordereddict' (deprecated)
> +    sed -i "30d" setup.py
> +    sed -i "21,24c from collections import OrderedDict" ntlmlib/messages.py
> +  '';
> +
> +  meta = {
> +    description = "A robust, fast and efficient ‘first-class’ Python Library for NTLM authentication, signing and encryption.";

```suggestion
    description = "A robust, fast and efficient ‘first-class’ Python Library for NTLM authentication, signing and encryption";
```
