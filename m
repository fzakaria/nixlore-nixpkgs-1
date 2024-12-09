From: "toast003" <toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] adjustor: init at 3.6.1
Date: Mon, 09 Dec 2024 09:32:32 +0000
Message-ID: <347279.c2527394485@nixpkgs.nixlore.dev>
In-Reply-To: <347279@nixpkgs.nixlore.dev>
References: <347279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347279#issuecomment-2527394485
X-GitHub-Login: toast003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, PPD emulation can be turned off as well as energy management, which I missed initially.

> Looking into Bazzite, Bazzite masks tuned on handhelds that use adjustor, while it's unmasked on laptops and other devices. Adjustor is only installed on handhelds afaict. I know they have plans for other types of devices but for now it seems like everyone is using tuned or PPD.

Adjustor does have some [logic to deal with this](https://github.com/hhd-dev/adjustor/blob/d664c31ead2fb1b499bb84df390c94bd6f78e761/src/adjustor/drivers/amd/__init__.py#L148) with `HHD_PPD_MASK`, however it involves masking ppd and tuned, which we can't do on NixOS. Apart from some nasty looking errors from systemctl it does work tho, so that's probably the way foward.
