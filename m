From: "thornycrackers" <thornycrackers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.filedate: init at 3.0
Date: Tue, 14 May 2024 15:05:29 +0000
Message-ID: <309885.rc1600210636@nixpkgs.nixlore.dev>
In-Reply-To: <309885.rc1595668816@nixpkgs.nixlore.dev>
References: <309885@nixpkgs.nixlore.dev> <309885.rc1595668816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309885#discussion_r1600210636
X-GitHub-Login: thornycrackers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/filedate/default.nix b/pkgs/development/python-modules/filedate/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +      --replace-fail 'desc = open("../ReadMe.md", encoding = "UTF-8").read().rstrip()' 'desc = open("ReadMe.md", encoding = "UTF-8").read().rstrip()'
> +
> +    # Disable renaming "filedate" dir back to "src"
> +    substituteInPlace setup.py \
> +      --replace-fail "if os.path.exists(__title__):" ""
> +    substituteInPlace setup.py \
> +      --replace-fail "	os.rename(__title__, directory)" ""
> +  '';

The [setup.py](https://github.com/kubinka0505/filedate/blob/master/Files/setup.py#L33-L38) reads the README.md for the description. I don't mind updating my PR so that the setup.py doesn't try to read the README.md, but, just confirming that's the intention.
