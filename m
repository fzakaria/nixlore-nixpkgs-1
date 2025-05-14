From: "yemouu" <yemouu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/ejabberd: configDir, other tweaks
Date: Wed, 14 May 2025 04:36:28 +0000
Message-ID: <361174.c2878647519@nixpkgs.nixlore.dev>
In-Reply-To: <361174@nixpkgs.nixlore.dev>
References: <361174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361174#issuecomment-2878647519
X-GitHub-Login: yemouu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something to note, the ejabberd package may need to depend on `imagemagickBig` instead of just `imagemagick`.

The [config docs](https://docs.ejabberd.im/admin/configuration/basic/#captcha) mention that their included captcha script requires imagemagick with ghostscript fonts, but the normal imagemagick package isn't built with ghostscript support.

Using the normal `imagemagick` package, this error appears in the service logs when starting ejabberd, but when overriding imagemagick in the ejabberd package with `imagemagickBig`, this error goes away.
```
convert: unable to read font `' @ error/annotate.c/RenderFreetype/1658.
```
