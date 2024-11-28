From: "sg-qwt" <sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git fails to fetch via curl 8.11.0
Date: Thu, 28 Nov 2024 14:40:12 +0000
Message-ID: <356114.c2506274818@nixpkgs.nixlore.dev>
In-Reply-To: <356114@nixpkgs.nixlore.dev>
References: <356114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356114#issuecomment-2506274818
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Scrumplex seems like commit [curl/curl@0cdde0f](https://github.com/curl/curl/commit/0cdde0fdfbeb8c35420f6d03fa4b77ed73497694) should also be added to `patches` of the curl package, since it fixes the same error for longer passwords (e.g., JWT tokens which are pretty long), just like @vcunat mentioned.
> 
> I've tested locally with just `curl` and I can validate that both patches are needed for the error to go away (with my netrc file).
> 
> See [curl/curl#15513](https://github.com/curl/curl/issues/15513)
> 
> Also, I've applied an overlay to my config which appears to fix the issue while it doesn't land on the stable channel (haven't tested extensively yet), feel free to copy: [diogotcorreia/dotfiles@b682341](https://github.com/diogotcorreia/dotfiles/commit/b68234101b62b52226a6b8c286bda282602db24f)

I tried your exact same patch. Doesn't seem to work for me. Still getting lots of `warning: error: unable to download...`.

Same errors described in https://github.com/NixOS/nixpkgs/issues/358271
