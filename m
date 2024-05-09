From: "thornycrackers" <thornycrackers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.filedate: init at 3.0
Date: Thu, 09 May 2024 22:03:18 +0000
Message-ID: <309885.rc1596032005@nixpkgs.nixlore.dev>
In-Reply-To: <309885.rc1595668816@nixpkgs.nixlore.dev>
References: <309885@nixpkgs.nixlore.dev> <309885.rc1595668816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309885#discussion_r1596032005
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

My only question is how do I then grab the README.md file that is located at the root?
