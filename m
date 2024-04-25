From: "bwkam" <bwkam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `weechatScripts.weechat-matrix`: `/upload <file>` doesn't work
Date: Thu, 25 Apr 2024 22:12:26 +0000
Message-ID: <306551.c2078258384@nixpkgs.nixlore.dev>
In-Reply-To: <306551@nixpkgs.nixlore.dev>
References: <306551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306551#issuecomment-2078258384
X-GitHub-Login: bwkam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
    addToSearchPath program_PYTHONPATH $out/${python.sitePackages}
    patchPythonScript $out/share/matrix.py
    substituteInPlace $out/${python.sitePackages}/matrix/server.py --replace \"matrix_sso_helper\" \"$out/bin/matrix_sso_helper\"
+substituteInPlace $out/${python.sitePackages}/matrix/uploads.py --replace \"matrix_upload\" \"$out/bin/matrix_upload\"
```
https://github.com/NixOS/nixpkgs/blob/572af610f6151fd41c212f897c71f7056e3fb518/pkgs/applications/networking/irc/weechat/scripts/weechat-matrix/default.nix#L90C1-L94C6

fixed, I can't PR myself though
