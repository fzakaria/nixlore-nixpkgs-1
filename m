From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-stage-1/plymouth: Password prompt takes a long time to appear
Date: Thu, 18 Jul 2024 03:58:59 +0000
Message-ID: <266804.c2235273955@nixpkgs.nixlore.dev>
In-Reply-To: <266804@nixpkgs.nixlore.dev>
References: <266804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266804#issuecomment-2235273955
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea, like I said, Plymouth just doesn't like SimpleDRM graphics, so it sits around for 8 seconds before giving up and using it anyway. The problem "goes away" if you include your graphics drivers in initrd (though this causes an unsightly graphical flicker during stage 1 that likely also takes some time), or you can force it to use SimpleDRM with `plymouth.use-simpledrm` on the cmdline.
