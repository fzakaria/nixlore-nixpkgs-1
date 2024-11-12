From: "dengert" <dengert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Yubikey not recognised by gpg
Date: Tue, 12 Nov 2024 14:29:35 +0000
Message-ID: <349249.c2470688305@nixpkgs.nixlore.dev>
In-Reply-To: <349249@nixpkgs.nixlore.dev>
References: <349249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349249#issuecomment-2470688305
X-GitHub-Login: dengert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Yubikey can have multiple applet on the same token, Try disabling all that you are not using via ykman. The PIV and OPENPGP can both use the the CCID. But OpenSC will try and use PIV before OPENPGP, If you need both in different applications see ENV OPENSC_DRIVER=    
Also see https://github.com/OpenSC/libp11/issues/558
